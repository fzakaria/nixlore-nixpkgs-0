From: "STRUCTiX" <STRUCTiX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] omniroute: init at 3.8.53, add nixos module
Date: Thu, 08 Oct 2026 08:39:58 +0000
Message-ID: <548454.rc4216797785@nixpkgs.nixlore.dev>
In-Reply-To: <548454.patch.a256277d436e@nixpkgs.nixlore.dev>
References: <548454@nixpkgs.nixlore.dev> <548454.patch.a256277d436e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548454#discussion_r4216797785
X-GitHub-Login: STRUCTiX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omniroute/package.nix b/pkgs/by-name/om/omniroute/package.nix
> @@ -0,0 +1,144 @@
> [...]
> +             --set-default CHROME_PATH ${lib.getExe ungoogled-chromium} \
> +             --set-default OMNIROUTE_LOGIN_BROWSER_PATH ${lib.getExe ungoogled-chromium}''}
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "AI gateway: one endpoint, 290+ providers (90+ free)";

The amount of providers changes on each release. A number-free description would be better.
