From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/uwsm: set default for waylandCompositors
Date: Wed, 07 Jan 2026 16:04:04 +0000
Message-ID: <474174.rc2669058442@nixpkgs.nixlore.dev>
In-Reply-To: <474174.patch.d3613b164df4@nixpkgs.nixlore.dev>
References: <474174@nixpkgs.nixlore.dev> <474174.patch.d3613b164df4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474174#discussion_r2669058442
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/uwsm.nix b/nixos/modules/programs/wayland/uwsm.nix
> @@ -107,33 +107,39 @@ in
> [...]
> +              prettyName
> +              comment
> +              binPath
> +              extraArgs
> +              ;
> +          }
> +        ) cfg.waylandCompositors;
> +      })

I think this would work even without the mkIf. Should I revert this change?
