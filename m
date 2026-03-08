From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.htmlit: init at 0.2.0
Date: Sun, 08 Mar 2026 22:47:55 +0000
Message-ID: <497915.rc2902545895@nixpkgs.nixlore.dev>
In-Reply-To: <497915.rc2902318119@nixpkgs.nixlore.dev>
References: <497915@nixpkgs.nixlore.dev> <497915.rc2902318119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497915#discussion_r2902545895
X-GitHub-Login: redianthus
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

Fixed.
