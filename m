From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colmena: modernize
Date: Tue, 23 Jun 2026 21:31:12 +0000
Message-ID: <534742.rc3463058078@nixpkgs.nixlore.dev>
In-Reply-To: <534742.patch.1eafe863b5aa@nixpkgs.nixlore.dev>
References: <534742@nixpkgs.nixlore.dev> <534742.patch.1eafe863b5aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534742#discussion_r3463058078
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/colmena/package.nix b/pkgs/by-name/co/colmena/package.nix
> @@ -8,19 +8,20 @@
> [...]
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "colmena";
>    version = "0.4.0";
>  
> +  __structuredAttrs = true;
> +
>    src = fetchFromGitHub {
>      owner = "zhaofengli";

Please update this to `"nix-community"` while you're at it. It would also be nice to add a link to the changelog to the metadata.
