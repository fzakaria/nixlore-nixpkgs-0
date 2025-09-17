From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_rapidjson:_don=E2=80=99t_build_examples?=
Date: Wed, 17 Sep 2025 03:47:33 +0000
Message-ID: <443632.rc2354220111@nixpkgs.nixlore.dev>
In-Reply-To: <443632.rc2354203113@nixpkgs.nixlore.dev>
References: <443632@nixpkgs.nixlore.dev> <443632.rc2354203113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443632#discussion_r2354220111
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rapidjson/package.nix b/pkgs/by-name/ra/rapidjson/package.nix
> @@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
>    cmakeFlags = [
>      (lib.cmakeBool "RAPIDJSON_BUILD_DOC" true)
>      (lib.cmakeBool "RAPIDJSON_BUILD_TESTS" true)
> -    (lib.cmakeBool "RAPIDJSON_BUILD_EXAMPLES" true)
> +    (lib.cmakeBool "RAPIDJSON_BUILD_EXAMPLES" false)

I guess my only thing is like, "should we say not to enable them," but meh.
