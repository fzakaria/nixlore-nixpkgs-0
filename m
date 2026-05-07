From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.modules: slight optimizations to override filtering
Date: Thu, 07 May 2026 18:02:54 +0000
Message-ID: <517603.c4399778661@nixpkgs.nixlore.dev>
In-Reply-To: <517603@nixpkgs.nixlore.dev>
References: <517603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517603#issuecomment-4399778661
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the same drv path for your example on your PR vs its base.
Maybe you were comparing a config that deploys a NIX_PATH or flake registry entry?
`nix-diff /nix/store/rzg059hyhaj75wg9msjz58yv0arrnyk2-nixos-system-nixos-26.05pre-git.drv /nix/store/s6b1b6iyj33zp2l11mvi9m109vmsldrr-nixos-system-nixos-26.05pre-git.drv` could reveal the reason perhaps?
