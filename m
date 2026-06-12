From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thokr: adopt
Date: Fri, 12 Jun 2026 22:31:45 +0000
Message-ID: <531168.rc3406556228@nixpkgs.nixlore.dev>
In-Reply-To: <531168.rc3406512211@nixpkgs.nixlore.dev>
References: <531168@nixpkgs.nixlore.dev> <531168.rc3406512211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531168#discussion_r3406556228
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thokr/package.nix b/pkgs/by-name/th/thokr/package.nix
> @@ -8,6 +8,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "thokr";
>    version = "0.4.1";
>  
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
>    src = fetchFromGitHub {
>      owner = "thatvegandev";

resolved in 9c0c9517bbcd8b04cdc039172ad7c52e0760b68b
