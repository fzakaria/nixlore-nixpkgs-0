From: "DaVinci42" <DaVinci42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qbitwebui: init at 1.4.0
Date: Mon, 16 Feb 2026 12:26:08 +0000
Message-ID: <476496.rc2812183130@nixpkgs.nixlore.dev>
In-Reply-To: <476496.patch.60b036bb1afc@nixpkgs.nixlore.dev>
References: <476496@nixpkgs.nixlore.dev> <476496.patch.60b036bb1afc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476496#discussion_r2812183130
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbitwebui/package.nix b/pkgs/by-name/qb/qbitwebui/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    mkdir -p $out/share/qbitwebui
> +    cp -r dist $out/share/qbitwebui/public
> +    echo "${finalAttrs.version}" > $out/share/qbitwebui/version.txt
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {

please update license, seems MIT
