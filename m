From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/cuda: document third-party pre-built CUDA binary cache
Date: Fri, 11 Sep 2026 08:42:24 +0000
Message-ID: <561684.c5631797388@nixpkgs.nixlore.dev>
In-Reply-To: <561684@nixpkgs.nixlore.dev>
References: <561684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561684#issuecomment-5631797388
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there, let me clarify the state of the caches that were mentioned here.

- Nix-community's cachix used to be where the CUDA team was sending their artifacts until ~1 year ago. It stopped receiving any store paths from CUDA-related jobsets.
- https://cache.nixos-cuda.org is the cache hosted by the CUDA team and filled by https://hydra.nixos-cuda.org. However, it's not for public consumption as we're not (yet) cleared to redistribute patched NVIDIA binaries. It's meant for the team's internal development activities.
- https://cache.flox.dev is the only entity that is officially authorized to redistribute those artifacts to the general public. So this is the one that should really be advertised to the wider audience (see [here](https://flox.dev/blog/the-flox-catalog-now-contains-nvidia-cuda/)).
