From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome2.gtksourceview: drop
Date: Wed, 20 May 2026 11:34:29 +0000
Message-ID: <522127.rc3273558775@nixpkgs.nixlore.dev>
In-Reply-To: <522127.rc3271902029@nixpkgs.nixlore.dev>
References: <522127@nixpkgs.nixlore.dev> <522127.rc3271902029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522127#discussion_r3273558775
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/lablgtk/default.nix b/pkgs/development/ocaml-modules/lablgtk/default.nix
> @@ -67,7 +66,6 @@ stdenv.mkDerivation {
>    buildInputs = [
>      gtk2
>      libgnomecanvas
> -    gtksourceview

@SuperSandro2000 what was your intention here? Should I remove the `ocamlPackages.lablgtk` package and all its transitive dependents as well?
