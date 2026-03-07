From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] colloid-cursors: init at 2025-07-19
Date: Sat, 07 Mar 2026 06:29:51 +0000
Message-ID: <487168.rc2899111153@nixpkgs.nixlore.dev>
In-Reply-To: <487168.patch.819c818085af@nixpkgs.nixlore.dev>
References: <487168@nixpkgs.nixlore.dev> <487168.patch.819c818085af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487168#discussion_r2899111153
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/colloid-cursors/package.nix b/pkgs/by-name/co/colloid-cursors/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    # Loosely based on the install script: https://github.com/vinceliuice/Colloid-icon-theme/blob/main/cursors/install.sh
> +    mkdir -p $out/share/icons
> +    cp -r cursors/dist${variantString} $out/share/icons/Colloid${variantString}-cursors

Can we just install both variant?
