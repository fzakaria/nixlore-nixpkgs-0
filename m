From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] electron: fix LLVM 21+ build by backporting patch
Date: Tue, 23 Sep 2025 06:43:24 +0000
Message-ID: <445370.c3322633027@nixpkgs.nixlore.dev>
In-Reply-To: <445370@nixpkgs.nixlore.dev>
References: <445370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445370#issuecomment-3322633027
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You built on x86_64-linux, yet on Hydra a dependency failed:
https://hydra.nixos.org/build/307984951/nixlog/1/tail

EDIT: hmm, same-hashed derivation doesn't fail for me locally (just a single attempt).  I don't know; let me retry on Hydra 🤷🏽   And that succeeded as well.
