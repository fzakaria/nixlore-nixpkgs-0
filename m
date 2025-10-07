From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brlaser: add patch for cmake minimum version
Date: Tue, 07 Oct 2025 14:46:35 +0000
Message-ID: <448946.rc2410903317@nixpkgs.nixlore.dev>
In-Reply-To: <448946.patch.c9c2a2f91687@nixpkgs.nixlore.dev>
References: <448946@nixpkgs.nixlore.dev> <448946.patch.c9c2a2f91687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448946#discussion_r2410903317
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brlaser/package.nix b/pkgs/by-name/br/brlaser/package.nix
> @@ -18,6 +19,14 @@ stdenv.mkDerivation rec {
>      hash = "sha256-a+TjLmjqBz0b7v6kW1uxh4BGzrYOQ8aMdVo4orZeMT4=";
>    };
>  
> +  patches = [

Please add a comment referencing the release number in which the fix is expected to appear
