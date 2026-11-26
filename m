From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] garage-webadmin: init at v0.2.3
Date: Thu, 26 Nov 2026 14:20:15 +0000
Message-ID: <593395.rc4709644389@nixpkgs.nixlore.dev>
In-Reply-To: <593395.patch.5f63715c7e25@nixpkgs.nixlore.dev>
References: <593395@nixpkgs.nixlore.dev> <593395.patch.5f63715c7e25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593395#discussion_r4709644389
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/garage-webadmin/package.nix b/pkgs/by-name/ga/garage-webadmin/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    description = "Web admin UI for Garage";
> +    changelog = "https://git.deuxfleurs.fr/Deuxfleurs/garage-webadmin/releases/tag/${finalAttrs.src.tag}";
> +    homepage = "https://git.deuxfleurs.fr/Deuxfleurs/garage-webadmin";
> +    license = lib.licenses.agpl3Only;
> +    maintainers = with lib.maintainers; [
> +      herbetom
> +      anish
> +    ];

Don't know if we want to replicate the garage maintainers here or if that should be a separate set.

(But i'm also considering whether the garage maintainer list needs some housekeeping to accurately represent the current state.)
