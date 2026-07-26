From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] assimp: devendor pugixml, rapidjson, and utf8cpp
Date: Sun, 26 Jul 2026 12:07:12 +0000
Message-ID: <538296.rc3652441482@nixpkgs.nixlore.dev>
In-Reply-To: <538296.rc3650166011@nixpkgs.nixlore.dev>
References: <538296@nixpkgs.nixlore.dev> <538296.rc3650166011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538296#discussion_r3652441482
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/assimp/package.nix b/pkgs/by-name/as/assimp/package.nix
> @@ -23,6 +26,15 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-QWBi1pl5C76UtPhB6SmFipm9oEdnfhELMT3MqfV6oxg=";
>    };
>  
> +  # assimp vendors many libraries that we have available in Nixpkgs, and offers
> +  # no good way of pulling them from non-vendored sources. We thus patch
> +  # the CMake declarations to do so.
> +  # https://github.com/assimp/assimp/issues/5286
> +  # also see:

Do I want many broken core packages when switching to gcc16? no 😂 I am just trying to be lazy in the future
