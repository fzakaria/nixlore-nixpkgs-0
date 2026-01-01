From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/cygwin: add cross bootstrap tools
Date: Thu, 01 Jan 2026 20:42:09 +0000
Message-ID: <475998.rc2656599385@nixpkgs.nixlore.dev>
In-Reply-To: <475998.patch.13cf3827d0a0@nixpkgs.nixlore.dev>
References: <475998@nixpkgs.nixlore.dev> <475998.patch.13cf3827d0a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475998#discussion_r2656599385
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/cygwin/make-bootstrap-tools.nix b/pkgs/stdenv/cygwin/make-bootstrap-tools.nix
> @@ -0,0 +1,99 @@
> [...]
> +
> +      inherit (pkgs.cygwin)
> +        newlib-cygwin
> +        w32api
> +        ;
> +
> +      curl = pkgs.curl.overrideAttrs (old: {
> +        # these use the build shebang

Is there a problem to leaving them in, broken?
