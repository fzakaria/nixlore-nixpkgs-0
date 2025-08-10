From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plus-jakarta-sans: init at 2.7.1
Date: Sun, 10 Aug 2025 10:21:22 +0000
Message-ID: <432478.rc2265217600@nixpkgs.nixlore.dev>
In-Reply-To: <432478.patch.4cf97d64a179@nixpkgs.nixlore.dev>
References: <432478@nixpkgs.nixlore.dev> <432478.patch.4cf97d64a179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432478#discussion_r2265217600
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plus-jakarta-sans/package.nix b/pkgs/by-name/pl/plus-jakarta-sans/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +    mkdir -p $out/share/fonts/truetype
> +    cp PlusJakartaSans-$version/*/PlusJakartaSans*.ttf $out/share/fonts/truetype
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

Nit: Using `with lib;` in a large attrset is generally discouraged since it's ambiguity and leads to potential name collisions
