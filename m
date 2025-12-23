From: "akgrant43" <akgrant43@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gscan2pdf
Date: Tue, 23 Dec 2025 06:00:32 +0000
Message-ID: <472749.c3685237063@nixpkgs.nixlore.dev>
In-Reply-To: <472749@nixpkgs.nixlore.dev>
References: <472749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472749#issuecomment-3685237063
X-GitHub-Login: akgrant43
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've posted a review in https://github.com/NixOS/nixpkgs/pull/472230.

@zax71 You can build the PR with:

```
nix-shell -p nixpkgs-review --run "nixpkgs-review pr 472230"
```
