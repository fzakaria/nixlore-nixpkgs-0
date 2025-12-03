From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stevia: init at 0.51.0
Date: Wed, 03 Dec 2025 20:53:25 +0000
Message-ID: <467590.rc2586579521@nixpkgs.nixlore.dev>
In-Reply-To: <467590.patch.d0945c121e7d@nixpkgs.nixlore.dev>
References: <467590@nixpkgs.nixlore.dev> <467590.patch.d0945c121e7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467590#discussion_r2586579521
X-GitHub-Login: ungeskriptet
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

I just noticed that mainProgram was wrong in my PR. It should be `phosh-osk-stevia` instead.
