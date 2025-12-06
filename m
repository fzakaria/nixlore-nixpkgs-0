From: "Naora" <Naora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.dream-html: 3.11.1 -> 3.11.2
Date: Sat, 06 Dec 2025 07:07:58 +0000
Message-ID: <468160.rc2594617020@nixpkgs.nixlore.dev>
In-Reply-To: <468160.patch.5cb4763dfc6b@nixpkgs.nixlore.dev>
References: <468160@nixpkgs.nixlore.dev> <468160.patch.5cb4763dfc6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468160#discussion_r2594617020
X-GitHub-Login: Naora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/dream-html/default.nix b/pkgs/development/ocaml-modules/dream-html/default.nix
> @@ -23,6 +23,5 @@ buildDunePackage {
>      description = "Write HTML directly in your OCaml source files with editor support";
>      license = lib.licenses.gpl3;
>      maintainers = [ lib.maintainers.naora ];
> -    broken = lib.versionAtLeast ppxlib.version "0.36";

Not sure about this change. When looking at dream-html.opam there is a minimal version set for ppxlib.
