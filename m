From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: llvmPackages_21 -> llvmPackages_23
Date: Wed, 02 Dec 2026 02:13:08 +0000
Message-ID: <562683.c7332598691@nixpkgs.nixlore.dev>
In-Reply-To: <562683@nixpkgs.nixlore.dev>
References: <562683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562683#issuecomment-7332598691
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we pushed a bunch of the fixes that have been pred (merged or otherwise) to the [`wip-llvm-23`](https://github.com/NixOS/nixpkgs/commits/wip-llvm-23) branch. it's being tested on hydra for aarch64-darwin now since there's currently some free compute while waiting for the current staging-next-26.11 cycle to finish.

results: https://hydra.nixos.org/eval/1832239?compare=1832225
