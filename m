From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: add root directory ownership check
Date: Tue, 12 Aug 2025 13:56:24 +0000
Message-ID: <432399.c3179459359@nixpkgs.nixlore.dev>
In-Reply-To: <432399@nixpkgs.nixlore.dev>
References: <432399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432399#issuecomment-3179459359
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This blocks the `nixos-unstable` channel now.  See:
https://hydra.nixos.org/build/304944627/nixlog/12/tail

Reproduce locally e.g. by `nix-build nixos/release.nix -A amazonImage.x86_64-linux`
