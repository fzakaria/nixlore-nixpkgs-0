From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlgg: init at 20260721
Date: Tue, 11 Aug 2026 09:58:21 +0000
Message-ID: <546715.rc3756935229@nixpkgs.nixlore.dev>
In-Reply-To: <546715.rc3752849762@nixpkgs.nixlore.dev>
References: <546715@nixpkgs.nixlore.dev> <546715.rc3752849762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546715#discussion_r3756935229
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mybuild/default.nix b/pkgs/development/ocaml-modules/mybuild/default.nix
> @@ -0,0 +1,17 @@
> [...]
> +buildDunePackage rec {
> +  pname = "mybuild";
> +  version = "7";
> +
> +  src = fetchFromGitHub {
> +    owner = "ygrek";
> +    repo = pname;
> +    rev = "v${version}";

Done in https://github.com/NixOS/nixpkgs/pull/546715/commits/51aade0444cbc45f8cc12d1fa014d69e2f607af9
