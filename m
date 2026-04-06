From: "eleinah" <eleinah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwig-studio6: init at 6.0
Date: Mon, 06 Apr 2026 07:51:05 +0000
Message-ID: <503451.rc3038454619@nixpkgs.nixlore.dev>
In-Reply-To: <503451.rc3038406859@nixpkgs.nixlore.dev>
References: <503451@nixpkgs.nixlore.dev> <503451.rc3038406859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503451#discussion_r3038454619
X-GitHub-Login: eleinah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwig-studio6/package.nix b/pkgs/by-name/bi/bitwig-studio6/package.nix
> @@ -0,0 +1,163 @@
> [...]
> +  wrapGAppsHook3,
> +  writeShellScript,
> +  xcb-imdkit,
> +  zlib,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "bitwig-studio";

I believe I forgot to change it back to have the 6 included honestly
