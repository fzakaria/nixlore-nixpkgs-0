From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlgg: init at 20260721
Date: Fri, 07 Aug 2026 17:44:44 +0000
Message-ID: <546715.rc3737678555@nixpkgs.nixlore.dev>
In-Reply-To: <546715.rc3737658461@nixpkgs.nixlore.dev>
References: <546715@nixpkgs.nixlore.dev> <546715.rc3737658461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546715#discussion_r3737678555
X-GitHub-Login: Niols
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

I'm sorry, I'm not sure what that means. Should I inline the keys in `ocamlPackages` as keys in the input of the whole file, rather than grabbing the whole set?
