From: "myypo" <myypo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgres-language-server: 0.20.0 -> 0.21.0
Date: Fri, 27 Feb 2026 21:34:59 +0000
Message-ID: <492585.rc2866297506@nixpkgs.nixlore.dev>
In-Reply-To: <492585.rc2866227003@nixpkgs.nixlore.dev>
References: <492585@nixpkgs.nixlore.dev> <492585.rc2866227003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492585#discussion_r2866297506
X-GitHub-Login: myypo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/postgres-language-server/package.nix b/pkgs/by-name/po/postgres-language-server/package.nix
> @@ -8,12 +8,12 @@
>  }:
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "postgres-language-server";
> -  version = "0.20.0";
> +  version = "0.21.0";
>  
>    src = fetchgit {

It used to fail with `fetchFromGitHub` due to it not performing deep clone or something along the lines but it works now. Changed.
