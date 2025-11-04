From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typstfmt: drop
Date: Tue, 04 Nov 2025 14:24:50 +0000
Message-ID: <455686.c3486266458@nixpkgs.nixlore.dev>
In-Reply-To: <455686@nixpkgs.nixlore.dev>
References: <455686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455686#issuecomment-3486266458
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that `typst-fmt` has been converted to throw in #456065 as below, do i need to modify/remove it?

```nix
typst-fmt = throw "'typst-fmt' has been renamed to/replaced by 'typstfmt'"; # Converted to throw 2025-10-27
```
