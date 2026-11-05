From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] maintainers/teams: document evolution and split of cuda team
Date: Thu, 05 Nov 2026 23:45:13 +0000
Message-ID: <583373.rc4487395500@nixpkgs.nixlore.dev>
In-Reply-To: <583373.patch.e00d0cf73920@nixpkgs.nixlore.dev>
References: <583373@nixpkgs.nixlore.dev> <583373.patch.e00d0cf73920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583373#discussion_r4487395500
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -179,8 +179,33 @@ with lib.maintainers;
> [...]
> +
> +    # https://discourse.nixos.org/t/cuda-is-dead-long-live-cuda/80942
> +    # https://discourse.nixos.org/t/announcing-the-nixos-cuda-maintainers-team-and-a-call-for-maintainers/18074
> +    scope = ''
> +      Supporting GPU-Accelerated Scientific Computing.
> +      Nixpkgs CUDA Team has split during NixCon Krakow,
> +      on September 25th, 2026; `teams.nv` (provisional name)
> +      picked up the `cudaPackages`.

I've decided I want a break before I look into an "Accelerators/SciComp/HPC" team or anything like that. I'm content with the transfers of ownership, as long as we keep the [record](https://someonex.net/s/diffuse/#flaw) straight and mark that the team split, and the new team adopted a different mission under a new name.
