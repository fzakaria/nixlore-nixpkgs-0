From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flarum: run composer update
Date: Sun, 07 Dec 2025 19:37:31 +0000
Message-ID: <468603.c3623054446@nixpkgs.nixlore.dev>
In-Reply-To: <468603@nixpkgs.nixlore.dev>
References: <468603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468603#issuecomment-3623054446
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, no need to answer. On aarch64-linux, I get the same as you:
```
error: hash mismatch in fixed-output derivation '/nix/store/042bfa4hqa518f2fgga5p1arp3ykw4p4-flarum-composer-vendor-1.8.1.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-peQMR7+Jx+oXo0HdXOHzTYB9Fn0AkELm43fiV4ssLnI=
```
