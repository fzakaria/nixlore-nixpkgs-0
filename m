From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: set `__darwinAllowLocalNetworking = true`
Date: Tue, 21 Apr 2026 11:06:00 +0000
Message-ID: <511869.rc3116965448@nixpkgs.nixlore.dev>
In-Reply-To: <511869.patch.025afd731a99@nixpkgs.nixlore.dev>
References: <511869@nixpkgs.nixlore.dev> <511869.patch.025afd731a99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511869#discussion_r3116965448
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
> @@ -57,6 +57,8 @@ stdenv.mkDerivation (finalAttrs: {
>      NODE_JQ_SKIP_INSTALL_BINARY = "true";
>      SHARP_IGNORE_GLOBAL_LIBVIPS = "1";
>    };
> +  # during build, vite tries to access localhost
> +  __darwinAllowLocalNetworking = true;

Good find.
