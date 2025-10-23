From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] apple-sdk_26: init at 26.0
Date: Thu, 23 Oct 2025 19:22:39 +0000
Message-ID: <454747.rc2456899872@nixpkgs.nixlore.dev>
In-Reply-To: <454747.rc2456013825@nixpkgs.nixlore.dev>
References: <454747@nixpkgs.nixlore.dev> <454747.rc2456013825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454747#discussion_r2456899872
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk-26-test/package.nix b/pkgs/by-name/ap/apple-sdk-26-test/package.nix
> @@ -0,0 +1,19 @@
> [...]
> +  lib,
> +  stdenv,
> +  meson,
> +  ninja,
> +}:
> +
> +stdenv.mkDerivation {
> +  name = "apple-sdk_26-test";

I did consider keeping it around in `passthru.tests` but came to the same conclusion about it not being super useful after this PR
