From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome2.gtksourceview: drop
Date: Wed, 20 May 2026 07:11:07 +0000
Message-ID: <522127.rc3271902029@nixpkgs.nixlore.dev>
In-Reply-To: <522127.patch.9ac26881e4c9@nixpkgs.nixlore.dev>
References: <522127@nixpkgs.nixlore.dev> <522127.patch.9ac26881e4c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522127#discussion_r3271902029
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/lablgtk/default.nix b/pkgs/development/ocaml-modules/lablgtk/default.nix
> @@ -67,7 +66,6 @@ stdenv.mkDerivation {
>    buildInputs = [
>      gtk2
>      libgnomecanvas
> -    gtksourceview

This change is wrong: it breaks the package…
