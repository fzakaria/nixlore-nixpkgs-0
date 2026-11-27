From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] garage-webadmin: init at v0.2.3
Date: Fri, 27 Nov 2026 16:24:59 +0000
Message-ID: <593395.rc4721665194@nixpkgs.nixlore.dev>
In-Reply-To: <593395.rc4709644389@nixpkgs.nixlore.dev>
References: <593395@nixpkgs.nixlore.dev> <593395.rc4709644389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593395#discussion_r4721665194
X-GitHub-Login: flokli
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

I think it's ok for now, and @ap-1 also LGTM'ed to be in this list, so let's merge IT as-is. We can still extend the maintainer list.
