From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elephant: init at 2.19.2, nixos/elephant: init service
Date: Sat, 07 Feb 2026 05:00:53 +0000
Message-ID: <483810.rc2777037036@nixpkgs.nixlore.dev>
In-Reply-To: <483810.patch.0e23c1af2212@nixpkgs.nixlore.dev>
References: <483810@nixpkgs.nixlore.dev> <483810.patch.0e23c1af2212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483810#discussion_r2777037036
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/elephant.nix b/nixos/modules/services/misc/elephant.nix
> @@ -0,0 +1,38 @@
> [...]
> +      };
> +    };
> +
> +    environment.systemPackages = [ cfg.package ];
> +  };
> +
> +  meta.maintainers = with lib.maintainers; [
> +    adamcstephens

I actually won't commit to maintaining the module as I won't use it myself.
