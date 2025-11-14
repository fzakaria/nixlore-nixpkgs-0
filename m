From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.tensorflow-probability: fix bazel build
Date: Fri, 14 Nov 2025 03:20:16 +0000
Message-ID: <460493.rc2525621502@nixpkgs.nixlore.dev>
In-Reply-To: <460493@nixpkgs.nixlore.dev>
References: <460493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460493#discussion_r2525621502
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow-probability/default.nix b/pkgs/development/python-modules/tensorflow-probability/default.nix
> @@ -77,14 +90,28 @@ let
> [...]
> +    ];
> +
>      bazelTargets = [ ":pip_pkg" ];
>      LIBTOOL = lib.optionalString stdenv.hostPlatform.isDarwin "${cctools}/bin/libtool";
>  
>      fetchAttrs = {
> -      sha256 = "sha256-TbWcWYidyXuAMgBnO2/k0NKCzc4wThf2uUeC3QxdBJY=";
> +      sha256 = "sha256-sS+sa4i3sWAQVUTT81bTANqXpqC6SZ7fPqdojc/kfCE=";

Is it possible to change to `hash`?
