From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tw: init at 0-unstable-2026-06-23
Date: Sun, 05 Jul 2026 13:44:52 +0000
Message-ID: <537035.rc3524999597@nixpkgs.nixlore.dev>
In-Reply-To: <537035.rc3524998197@nixpkgs.nixlore.dev>
References: <537035@nixpkgs.nixlore.dev> <537035.rc3524998197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537035#discussion_r3524999597
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/tw/default.nix b/pkgs/development/ocaml-modules/tw/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    dune install --prefix=$bin --libdir=$lib/lib/ocaml/${ocaml.version}/site-lib
> +    runHook postInstall
> +  '';
> +
> +  meta = {

~~And `versionCheckHook` if possible.~~

EDIT: nevermind it's an unstable version.
