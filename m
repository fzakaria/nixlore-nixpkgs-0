From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanoboyadvance: 1.8.2 -> 1.8.3
Date: Sun, 26 Jul 2026 16:04:29 +0000
Message-ID: <538223.rc3652880615@nixpkgs.nixlore.dev>
In-Reply-To: <538223.patch.334f97463d98@nixpkgs.nixlore.dev>
References: <538223@nixpkgs.nixlore.dev> <538223.patch.334f97463d98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538223#discussion_r3652880615
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nanoboyadvance/package.nix b/pkgs/by-name/na/nanoboyadvance/package.nix
> @@ -22,39 +25,50 @@ let
> [...]
> +    export AR="gcc-ar"
> +    export RANLIB="gcc-ranlib"
> +  '';
> +
>    cmakeFlags = [
>      (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_GLAD" "${gladSrc}")
>      (lib.cmakeBool "USE_SYSTEM_FMT" true)
>      (lib.cmakeBool "USE_SYSTEM_TOML11" true)

`USE_SYSTEM_*` is no longer respected, remove it please
