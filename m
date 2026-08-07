From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlgg: init at 20260721
Date: Fri, 07 Aug 2026 17:41:48 +0000
Message-ID: <546715.rc3737658461@nixpkgs.nixlore.dev>
In-Reply-To: <546715.patch.b247fea8f5fc@nixpkgs.nixlore.dev>
References: <546715@nixpkgs.nixlore.dev> <546715.patch.b247fea8f5fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546715#discussion_r3737658461
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlgg/package.nix b/pkgs/by-name/sq/sqlgg/package.nix
> @@ -0,0 +1,33 @@
> +{
> +  ocamlPackages,
> +  fetchFromGitHub,
> +  ...
> +}:
> +
> +ocamlPackages.buildDunePackage rec {

final attrs fixed point is already available for dune (also below)
