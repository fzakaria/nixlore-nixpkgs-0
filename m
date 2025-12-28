From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmd-server: init at 0.13.0
Date: Sun, 28 Dec 2025 17:49:11 +0000
Message-ID: <474652.rc2649837654@nixpkgs.nixlore.dev>
In-Reply-To: <474652.patch.082e5c895195@nixpkgs.nixlore.dev>
References: <474652@nixpkgs.nixlore.dev> <474652.patch.082e5c895195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474652#discussion_r2649837654
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fm/fmd-server/package.nix b/pkgs/by-name/fm/fmd-server/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    hash = "sha256-pIVsdoen45YWG/V8qW/DE/yet4o+8MqpVHgHh70Fty8=";
> +  };
> +in
> +buildGoModule {
> +  inherit pname version src;
> +
> +  vendorHash = "sha256-d8QP6k7vEX0jBcpIMZymgOFYyKqGhND4Xa+mANg172s=";
> +

add `versionCheckHook`

and add `nix-update-script` please
