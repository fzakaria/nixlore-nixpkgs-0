From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bolt-launcher: 0.20.0 -> 0.20.6
Date: Sat, 27 Dec 2025 23:22:06 +0000
Message-ID: <466944.rc2649376289@nixpkgs.nixlore.dev>
In-Reply-To: <466944.patch.1ca4f521dd58@nixpkgs.nixlore.dev>
References: <466944@nixpkgs.nixlore.dev> <466944.patch.1ca4f521dd58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466944#discussion_r2649376289
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
> @@ -23,34 +23,38 @@
> [...]
>  in
>  let
>    bolt = stdenv.mkDerivation (finalAttrs: {
>      pname = "bolt-launcher";
> -    version = "0.20.0";
> +    version = "0.20.6";
>  
>      src = fetchFromGitHub {

Considering this the last tagged release on GitHub (https://github.com/Adamcake/Bolt/releases/tag/0.20.6) and the repository is archived, it should be fine to switch to Codeberg now.
