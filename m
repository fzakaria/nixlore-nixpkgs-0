From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unocss-language-server: init at 0.1.8
Date: Sat, 04 Jul 2026 09:34:44 +0000
Message-ID: <479027.rc3522933092@nixpkgs.nixlore.dev>
In-Reply-To: <479027.patch.9d82d8bd2d51@nixpkgs.nixlore.dev>
References: <479027@nixpkgs.nixlore.dev> <479027.patch.9d82d8bd2d51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479027#discussion_r3522933092
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unocss-language-server/package.nix b/pkgs/by-name/un/unocss-language-server/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Language server for UnoCSS";
> +    homepage = "https://github.com/xna00/unocss-language-server";
> +    changelog = "https://github.com/xna00/unocss-language-server/releases/tag/v${finalAttrs.version}";

This doesnt exist.
