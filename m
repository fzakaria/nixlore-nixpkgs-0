From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lychee: 0.21.0 -> 0.22.0-unstable-2025-12-05
Date: Mon, 02 Feb 2026 09:19:35 +0000
Message-ID: <468140.rc2753348063@nixpkgs.nixlore.dev>
In-Reply-To: <468140.patch.4f9b3c25488c@nixpkgs.nixlore.dev>
References: <468140@nixpkgs.nixlore.dev> <468140.patch.4f9b3c25488c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468140#discussion_r2753348063
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ly/lychee/package.nix b/pkgs/by-name/ly/lychee/package.nix
> @@ -17,12 +17,13 @@ let
>  in
>  rustPlatform.buildRustPackage rec {
>    pname = "lychee";
> -  version = "0.21.0";
> +  version = "0.22.0";

I think this should use an unstable version instead: https://github.com/NixOS/nixpkgs/tree/master/pkgs#versioning
