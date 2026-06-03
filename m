From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut2004: init at OldUnreal patch 3374-preview-23
Date: Wed, 03 Jun 2026 09:18:18 +0000
Message-ID: <519077.c4610829876@nixpkgs.nixlore.dev>
In-Reply-To: <519077@nixpkgs.nixlore.dev>
References: <519077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519077#issuecomment-4610829876
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not quite sure why these dependencies are missing, this is a nixos build vm on my darwin system. Do you know that ut2004 actually does contain aarch64-linux code support?

The Linux patch contains the binaries for aarch64 yes.  
Could be due to vendored libs such as libsdl that were not removed from SystemARM64.

Just pushed a fix, will test.

```bash
nix run 'nixpkgs#nixpkgs-review' -- pr --post-result --systems 'x86_64-linux aarch64-linux' 519077
```
