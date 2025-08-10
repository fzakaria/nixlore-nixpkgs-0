From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plus-jakarta-sans: init at 2.7.1
Date: Sun, 10 Aug 2025 10:25:28 +0000
Message-ID: <432478.rc2265219034@nixpkgs.nixlore.dev>
In-Reply-To: <432478.patch.4cf97d64a179@nixpkgs.nixlore.dev>
References: <432478@nixpkgs.nixlore.dev> <432478.patch.4cf97d64a179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432478#discussion_r2265219034
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plus-jakarta-sans/package.nix b/pkgs/by-name/pl/plus-jakarta-sans/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    cp PlusJakartaSans-$version/*/PlusJakartaSans*.ttf $out/share/fonts/truetype
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://www.tokotype.com/custom-fonts/plusjakarta";
> +    description = "Typeface designed for Jakarta 'City of collaboration' program in 2020";

Personally, I prefer writing descriptions that include details, like: "A fresh take on geometric sans serif styles, designed by Gumpita Rahayu of Tokotype."
