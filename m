From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/uwsm: set default for waylandCompositors
Date: Wed, 07 Jan 2026 17:11:58 +0000
Message-ID: <474174.rc2669309504@nixpkgs.nixlore.dev>
In-Reply-To: <474174.rc2669058442@nixpkgs.nixlore.dev>
References: <474174@nixpkgs.nixlore.dev> <474174.rc2669058442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474174#discussion_r2669309504
X-GitHub-Login: andresilva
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

See my comment below.
