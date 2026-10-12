From: "kraftnix" <kraftnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor + 2.1.1867 -> 2.4.2373; suwayomi-webui: init at 20260929.01
Date: Mon, 12 Oct 2026 20:05:16 +0000
Message-ID: <560397.c6131721176@nixpkgs.nixlore.dev>
In-Reply-To: <560397@nixpkgs.nixlore.dev>
References: <560397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560397#issuecomment-6131721176
X-GitHub-Login: kraftnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the latest force-push I am unable to build this through, I am now getting a hash mismatch for the pnpm-deps:
```
error: hash mismatch in fixed-output derivation '/nix/store/9vkr6frz9qssrflhx4bllj4wcgiy3m2b-suwayomi-webui-pnpm-deps.drv':
          specified: sha256-bmnofOpO7JFlOogzwTbMvydKXcNtDI7mO1Zd/rZShlA=
             got:    sha256-AN4ZDHweXsLeyIAtuIpHOvpX2kxUDp0TDad4dxNQpIg=
```
