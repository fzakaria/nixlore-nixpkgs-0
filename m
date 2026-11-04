From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] maintainers/teams: document evolution and split of cuda team
Date: Wed, 04 Nov 2026 23:20:00 +0000
Message-ID: <583373.rc4474586231@nixpkgs.nixlore.dev>
In-Reply-To: <583373.patch.e00d0cf73920@nixpkgs.nixlore.dev>
References: <583373@nixpkgs.nixlore.dev> <583373.patch.e00d0cf73920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583373#discussion_r4474586231
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -181,6 +181,20 @@ with lib.maintainers;
> [...]
> +      GaetanLepage
> +      prusnak
> +      samuela
> +      SomeoneSerge
> +    ];
> +    # https://discourse.nixos.org/t/announcing-the-nixos-cuda-maintainers-team-and-a-call-for-maintainers/18074
> +    scope = "Supporting GPU-Accelerated Scientific Computing";
> +    shortName = "Cuda";

Looking forward to find out how nixos-homepage and SNO handle the name collisions 🙃 

EDIT: https://web.archive.org/web/20261104235050/https://github.com/NixOS/nixpkgs/actions/runs/41932698843/job/126933521471?pr=583373#annotation:7:847
