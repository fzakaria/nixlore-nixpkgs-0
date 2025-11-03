From: "RaHoni" <RaHoni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jameica: 2.10.5 -> 2.12.0
Date: Mon, 03 Nov 2025 16:15:42 +0000
Message-ID: <457801.rc2487066331@nixpkgs.nixlore.dev>
In-Reply-To: <457801.rc2486988948@nixpkgs.nixlore.dev>
References: <457801@nixpkgs.nixlore.dev> <457801.rc2486988948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457801#discussion_r2487066331
X-GitHub-Login: RaHoni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jameica/package.nix b/pkgs/by-name/ja/jameica/package.nix
> @@ -50,8 +48,8 @@ stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "willuhn";
>      repo = "jameica";
> -    rev = "V_${builtins.replaceStrings [ "." ] [ "_" ] _version}_BUILD_${_build}";
> -    hash = "sha256-xzSyq5Cse/TCzyb/eQNZyQS/I3mcPsvzWk3VjZg95gE=";
> +    rev = "b74b160643b18171d2d185b80b60e82a02a75898";

Yeah. Definitely especially if they don't speak german for the website of the dev. I have added your comment
