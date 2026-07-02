From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] croc: 10.4.4 -> 10.4.5
Date: Thu, 02 Jul 2026 04:40:11 +0000
Message-ID: <537047.c4862257172@nixpkgs.nixlore.dev>
In-Reply-To: <537047@nixpkgs.nixlore.dev>
References: <537047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537047#issuecomment-4862257172
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source has a hash mismatch now.  Perhaps upstream has moved the tag in the meantime.
```
$ nix build -f. croc.src
error: hash mismatch in fixed-output derivation '/nix/store/g9gk03ndsdcxqwnfpf7j5bnglp0nbac6-source.drv':
         specified: sha256-EbOjLR9xQMY2D+roK/Fv1so5FZwZ2RmNetLxq0WIw2g=
            got:    sha256-u262LwHUL6+rPE7nzIda7W5dAXaikQ/cKwtUEIbcbH0=
```
