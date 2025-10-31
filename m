From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: add extraNixpkgsConfig argument
Date: Fri, 31 Oct 2025 10:45:16 +0000
Message-ID: <457204.c3472463141@nixpkgs.nixlore.dev>
In-Reply-To: <457204@nixpkgs.nixlore.dev>
References: <457204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457204#issuecomment-3472463141
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As part as the [NixOS CUDA](https://nixos-cuda.org) effort, we would like to generate an hydra jobset that rebuilds all packages affected by `cudaSupport`. Currently, the [`release-cuda.nix`](https://github.com/NixOS/nixpkgs/blob/cd5bfc082fe97f2aa078b9154e3eb030a44dc7d7/pkgs/top-level/release-cuda.nix) release-file is hard-coding a short-list of some relevant packages.
> 
> I would like to leverage the `ci/eval` code to _diff_ the package set with and without `cudaSupport` enabled.

Does that mean you want to run the `ci/eval` diff code as *part of* `release-cuda.nix`? I'm not sure how these play together, yet.
