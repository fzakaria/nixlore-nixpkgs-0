From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.triton: 3.5.1 -> 3.6.0; python3Packages.torch: 2.9.1 -> 2.10.0
Date: Thu, 28 May 2026 13:45:32 +0000
Message-ID: <484881.c4564609207@nixpkgs.nixlore.dev>
In-Reply-To: <484881@nixpkgs.nixlore.dev>
References: <484881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484881#issuecomment-4564609207
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As you can see here https://hydra.nixos-cuda.org/jobset/nixos-cuda/cuda-packages-unstable#tabs-jobs, CUDA team's Hydra only builds packages for 3.13 and 3.14, as only those versions are fully built by Nixpkgs infrastructure, see https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L5020-L5024 - only they are marked for recursing into them.
