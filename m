From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.typegist: init at 0.0.0
Date: Fri, 04 Sep 2026 09:40:28 +0000
Message-ID: <559346.rc3932761688@nixpkgs.nixlore.dev>
In-Reply-To: <559346.patch.0fda9d56b18c@nixpkgs.nixlore.dev>
References: <559346@nixpkgs.nixlore.dev> <559346.patch.0fda9d56b18c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559346#discussion_r3932761688
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/typegist/default.nix b/pkgs/development/ocaml-modules/typegist/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +buildTopkgPackage rec {
> +  pname = "typegist";
> +  version = "0.0.0";
> +
> +  minimalOCamlVersion = "5.5.0";
> +
> +  src = fetchzip {

`fetchurl` might be a good choice there.
