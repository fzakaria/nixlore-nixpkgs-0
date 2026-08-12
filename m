From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlgg: init at 20260721
Date: Wed, 12 Aug 2026 15:21:46 +0000
Message-ID: <546715.rc3767772556@nixpkgs.nixlore.dev>
In-Reply-To: <546715.rc3752601749@nixpkgs.nixlore.dev>
References: <546715@nixpkgs.nixlore.dev> <546715.rc3752601749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546715#discussion_r3767772556
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlgg/package.nix b/pkgs/by-name/sq/sqlgg/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +ocamlPackages.buildDunePackage rec {
> +  pname = "sqlgg";
> +  version = "20260721";
> +
> +  src = fetchFromGitHub {
> +    owner = "ygrek";
> +    repo = pname;

yep and we are generally moving away from that pattern because when combined with finalAttrs it can easily break the download and it only continues to work because it is a FOD
