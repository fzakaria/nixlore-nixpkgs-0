From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stevia: init at 0.51.0
Date: Wed, 03 Dec 2025 21:03:14 +0000
Message-ID: <467590.rc2586603417@nixpkgs.nixlore.dev>
In-Reply-To: <467590.rc2586579521@nixpkgs.nixlore.dev>
References: <467590@nixpkgs.nixlore.dev> <467590.rc2586579521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467590#discussion_r2586603417
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stevia/package.nix b/pkgs/by-name/st/stevia/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  meta = {
> +    description = "A user friendly on screen keyboard for Phosh";
> +    homepage = "https://gitlab.gnome.org/World/Phosh/stevia";
> +    changelog = "https://gitlab.gnome.org/World/Phosh/stevia/-/releases/v${finalAttrs.version}";
> +    license = with lib.licenses; [ gpl3Plus ];
> +    platforms = lib.platforms.linux;
> +    maintainers = with lib.maintainers; [ ungeskriptet ];
> +    mainProgram = "stevia";

I'll fix that here thanks
