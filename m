From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/cygwin: add cross bootstrap tools
Date: Fri, 02 Jan 2026 01:13:38 +0000
Message-ID: <475998.rc2656714948@nixpkgs.nixlore.dev>
In-Reply-To: <475998.rc2656599385@nixpkgs.nixlore.dev>
References: <475998@nixpkgs.nixlore.dev> <475998.rc2656599385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475998#discussion_r2656714948
X-GitHub-Login: eveeifyeve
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

I agree with this it needs to be done. To move this into curl before this pr can be merged.
