From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.{colombe,letters}: init at 0.12.0 resp. 0.4.0
Date: Thu, 31 Jul 2025 11:19:17 +0000
Message-ID: <429562.rc2245098034@nixpkgs.nixlore.dev>
In-Reply-To: <429562.rc2243462293@nixpkgs.nixlore.dev>
References: <429562@nixpkgs.nixlore.dev> <429562.rc2243462293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429562#discussion_r2245098034
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/colombe/default.nix b/pkgs/development/ocaml-modules/colombe/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +in
> +buildDunePackage {
> +  inherit pname version;
> +  minimalOCamlVersion = "4.03";
> +  src = fetchFromGitHub {
> +    owner = "mirage";
> +    repo = pname;
> +    rev = "v${version}";

If you have to override pname you break the derivation
