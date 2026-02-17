From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsi686Linux.nodejs-slim: fix build
Date: Tue, 17 Feb 2026 07:09:31 +0000
Message-ID: <491194.c3912741470@nixpkgs.nixlore.dev>
In-Reply-To: <491194@nixpkgs.nixlore.dev>
References: <491194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491194#issuecomment-3912741470
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch now fails hash check for me:

```
$ nix build github:NixOS/nixpkgs/pull/491194/merge#pkgsi686Linux.nodejs-slim
error: hash mismatch in fixed-output derivation '/nix/store/3mn86ixjy8byfcq7mpv0g88jckhm33fd-f13d7bf69a7f1642fb5b1b624eff1a50ceb71849.patch?full_index=1.drv':
         specified: sha256-NXnu4sZ3VKhjQe1LMaNnFD+i3KZ5Bp4mRYbAAJyZCbg=
            got:    sha256-4PZq1gG/K+FwAM06VIXYoSNJeOYe37kfKW0jqczeXbc=
```
