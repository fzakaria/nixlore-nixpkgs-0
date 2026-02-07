From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update references to `nixfmt-rfc-style` to `treefmt`
Date: Sat, 07 Feb 2026 21:59:34 +0000
Message-ID: <486664.rc2778132015@nixpkgs.nixlore.dev>
In-Reply-To: <486664.rc2763622290@nixpkgs.nixlore.dev>
References: <486664@nixpkgs.nixlore.dev> <486664.rc2763622290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486664#discussion_r2778132015
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/shell.nix b/pkgs/development/lisp-modules/shell.nix
> @@ -1,10 +1,10 @@
>  let
> -  pkgs = import ../../../. { };
> -  inherit (pkgs) mkShellNoCC sbcl nixfmt-rfc-style;
> +  inherit (import ../../../ci { }) pkgs fmt;

Done!
