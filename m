From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_rapidjson:_don=E2=80=99t_build_examples?=
Date: Wed, 17 Sep 2025 03:37:15 +0000
Message-ID: <443632.rc2354203113@nixpkgs.nixlore.dev>
In-Reply-To: <443632.patch.2ca025c38eeb@nixpkgs.nixlore.dev>
References: <443632@nixpkgs.nixlore.dev> <443632.patch.2ca025c38eeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443632#discussion_r2354203113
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

Doesn't matter much, but add a comment like we do below for cxx11? /shrug
