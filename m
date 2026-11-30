From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] martin: adding darwin support
Date: Mon, 30 Nov 2026 21:27:33 +0000
Message-ID: <594959.rc4745745493@nixpkgs.nixlore.dev>
In-Reply-To: <594959.patch.3365042888d1@nixpkgs.nixlore.dev>
References: <594959@nixpkgs.nixlore.dev> <594959.patch.3365042888d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594959#discussion_r4745745493
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maplibre-native/package.nix b/pkgs/by-name/ma/maplibre-native/package.nix
> @@ -165,6 +170,6 @@ stdenv.mkDerivation {
>      license = lib.licenses.bsd2;
>      maintainers = with lib.maintainers; [ ericson2314 ];
>      teams = [ lib.teams.geospatial ];
> -    platforms = lib.platforms.linux;
> +    platforms = lib.platforms.linux ++ [ "aarch64-darwin" ];

Use `lib.platforms.darwin`
