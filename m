From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lix: init buildMachines
Date: Tue, 07 Jul 2026 06:44:11 +0000
Message-ID: <537162.rc3534219557@nixpkgs.nixlore.dev>
In-Reply-To: <537162.patch.2619c3a59a40@nixpkgs.nixlore.dev>
References: <537162@nixpkgs.nixlore.dev> <537162.patch.2619c3a59a40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537162#discussion_r3534219557
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/lix-remote-build.nix b/nixos/modules/config/lix-remote-build.nix
> @@ -0,0 +1,220 @@
> [...]
> +          };
> +        };
> +        freeformType = format.type;
> +      };
> +    };
> +  };
> +
> +  config = mkIf (config.nix.enable && cfg.buildMachines.machines != { }) {

I do still wonder... If `config.lix.enable` ever becomes a thing, this will have to change. I am not entirely sure how future-proof this conditional is. Would love some insight from lix team about future plans here.
