From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.dream-html: 3.11.1 -> 3.11.2
Date: Fri, 12 Dec 2025 16:50:17 +0000
Message-ID: <468160.rc2614924763@nixpkgs.nixlore.dev>
In-Reply-To: <468160.rc2594617020@nixpkgs.nixlore.dev>
References: <468160@nixpkgs.nixlore.dev> <468160.rc2594617020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468160#discussion_r2614924763
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/dream-html/default.nix b/pkgs/development/ocaml-modules/dream-html/default.nix
> @@ -23,6 +23,5 @@ buildDunePackage {
>      description = "Write HTML directly in your OCaml source files with editor support";
>      license = lib.licenses.gpl3;
>      maintainers = [ lib.maintainers.naora ];
> -    broken = lib.versionAtLeast ppxlib.version "0.36";

Put another way, before the `broken` attribute was added to reflect that current builds in nixpkgs were impossible, there was no `broken` attribute at all, yet the package still had minimum dependencies on other things.
