From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_31: Add tarball fetcher URL check patch
Date: Mon, 08 Dec 2025 17:36:16 +0000
Message-ID: <469049.c3628205635@nixpkgs.nixlore.dev>
In-Reply-To: <469049@nixpkgs.nixlore.dev>
References: <469049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469049#issuecomment-3628205635
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat from https://github.com/NixOS/nixpkgs/pull/468208#issuecomment-3626314109: I'm having trouble reproducing this on both Linux and the nix-community builder. Maybe you can take a look?

If this doesn't work we might need to revert the appendPatches and wait until 2.31.3, or revert https://github.com/NixOS/nix/commit/196c21c5a0e2f9b3149689ea36789cf0478d893a

cc @xokdvium from Matrix
