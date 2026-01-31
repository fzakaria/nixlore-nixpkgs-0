From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] suitesparse: 7.10.0 -> 7.14.1
Date: Sat, 31 Jan 2026 15:15:08 +0000
Message-ID: <485208.rc2749668349@nixpkgs.nixlore.dev>
In-Reply-To: <485208.rc2748836903@nixpkgs.nixlore.dev>
References: <485208@nixpkgs.nixlore.dev> <485208.rc2748836903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485208#discussion_r2749668349
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/suitesparse/default.nix b/pkgs/development/libraries/science/math/suitesparse/default.nix

I'll add the option to use accelerate for Darwin.

My understanding is that CMake would find a suitable BLAS implementation if `BLA_VENDOR` is unset or `ANY`: https://github.com/DrTimothyAldenDavis/SuiteSparse/blob/9759b8c7538ecc92f9aa76b19fbf3f266432d113/README.md?plain=1#L992-L997

You're saying that on Apple platforms it won't default to using Accelerate?
