From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilinggallery: init at 0.3.0
Date: Sat, 09 Aug 2025 00:25:56 +0000
Message-ID: <431968.rc2264157180@nixpkgs.nixlore.dev>
In-Reply-To: <431968.rc2263663657@nixpkgs.nixlore.dev>
References: <431968@nixpkgs.nixlore.dev> <431968.rc2263663657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431968#discussion_r2264157180
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tilinggallery/package.nix b/pkgs/by-name/ti/tilinggallery/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +      - tiling with recursive triangle subdivision
> +
> +      This project is ideal for generating mathematical and artistic
> +      patterns based on non-periodic tilings.
> +    '';
> +    homepage = "https://github.com/roothch/TilingGallery";
> +    changelog = "https://github.com/roothch/TilingGallery/releases/tag/${finalAttrs.src.tag}";
> +    license = lib.licenses.gpl3;

It's not specified by the upstream.  I'm defaulting this to `gpl3Only`
