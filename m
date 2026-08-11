From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlgg: init at 20260721
Date: Tue, 11 Aug 2026 09:57:32 +0000
Message-ID: <546715.rc3756930156@nixpkgs.nixlore.dev>
In-Reply-To: <546715.rc3752601749@nixpkgs.nixlore.dev>
References: <546715@nixpkgs.nixlore.dev> <546715.rc3752601749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546715#discussion_r3756930156
X-GitHub-Login: Niols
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

Done in https://github.com/NixOS/nixpkgs/pull/546715/commits/b7ecf48878c131c22f7c41ed041451dddc783964. I suppose the concept is that it's only “luck” that the name of the GitHub repo and the name of the package coincide, while for the version it makes more sense because that is _meant_ to be the same?
