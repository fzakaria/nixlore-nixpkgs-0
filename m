From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Fri, 03 Oct 2025 18:59:17 +0000
Message-ID: <437723.rc2403045450@nixpkgs.nixlore.dev>
In-Reply-To: <437723.patch.f5deefd4631e@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.patch.f5deefd4631e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2403045450
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix

Make sure that specifying these as config options doesn't change evaluation semantics. (Note to self: this was observed while tooling around in `nix-nixpkgs-review` trying to generate attribute paths of packages which depend on CUDA.)
