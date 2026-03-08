From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.htmlit: init at 0.2.0
Date: Sun, 08 Mar 2026 19:42:41 +0000
Message-ID: <497915.rc2902318119@nixpkgs.nixlore.dev>
In-Reply-To: <497915.patch.c7346270dd79@nixpkgs.nixlore.dev>
References: <497915@nixpkgs.nixlore.dev> <497915.patch.c7346270dd79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497915#discussion_r2902318119
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/htmlit/default.nix b/pkgs/development/ocaml-modules/htmlit/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +buildTopkgPackage rec {
> +  pname = "htmlit";
> +  version = "0.2.0";
> +
> +  minimalOCamlVersion = "4.14.0";
> +
> +  src = fetchzip {

Why not using `fetchurl`?
