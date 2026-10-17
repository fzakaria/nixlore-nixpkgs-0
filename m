From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/cuda: document third-party pre-built CUDA binary cache
Date: Sat, 17 Oct 2026 11:55:12 +0000
Message-ID: <561684.rc4302568045@nixpkgs.nixlore.dev>
In-Reply-To: <561684.patch.1118dbf97b72@nixpkgs.nixlore.dev>
References: <561684@nixpkgs.nixlore.dev> <561684.patch.1118dbf97b72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561684#discussion_r4302568045
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/cuda.section.md b/doc/languages-frameworks/cuda.section.md
> @@ -47,6 +47,27 @@ Certain CUDA capabilities are not targeted by default, including capabilities be
> [...]
> +
> +Flox evaluates and builds CUDA packages against revisions from its own Nixpkgs fork at `https://github.com/flox/nixpkgs`, which tracks the upstream `nixos-unstable` branch across four Flox-maintained branches (`unstable`, `staging`, `stable`, and `lts`). These branch names describe _Flox’s_ Nixpkgs update schedules, _not_ the stability of the software they reference. In general Flox’s `unstable` branch tracks upstream `nixos-unstable` most closely, sampling and updating on a daily schedule.
> +
> +Notably, Flox does not currently build against Nixpkgs [release channels](#how-channels-work), so users that pin to revisions from these channels are unlikely to get a cache hit from the Flox binary cache. Because different Nixpkgs revisions can produce different store paths for the same package, using a Nixpkgs revision that Flox builds against significantly increases the likelihood of a cache hit.
> +
> +For instructions on configuring Nix to use the Flox binary cache, maximizing the likelihood of CUDA cache hits, and controlling which builds query the cache, see [CUDA packages in the Flox Catalog and binary cache](https://flox.dev/docs/concepts/cuda-catalog-and-cache) in Flox’s documentation.
> +
> +**Note**: The pre-built CUDA software in the Flox binary cache is based entirely on the work of the [Nixpkgs CUDA maintainers](https://nixos.org/community/teams/cuda/). The CUDA team packages NVIDIA CUDA software for Nixpkgs and tests CUDA-enabled packages against CUDA dependencies to verify that they build and link correctly. CUDA-on-Nix would not be a reality without this team.

See how to make a proper note, we have support for GitHub admonitions and fenced divs. Choose one.
