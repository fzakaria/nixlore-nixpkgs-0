From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitte: init at 0.6.1
Date: Mon, 01 Jun 2026 00:41:02 +0000
Message-ID: <524465.rc3331192910@nixpkgs.nixlore.dev>
In-Reply-To: <524465.patch.0febaeb18bc9@nixpkgs.nixlore.dev>
References: <524465@nixpkgs.nixlore.dev> <524465.patch.0febaeb18bc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524465#discussion_r3331192910
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitte/package.nix b/pkgs/by-name/gi/gitte/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  libgit2,
> +  zlib,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "gitte";
> +  version = "0.5.0";
> +
> +  __structuredAttrs = true;

Has `__structuredAttrs` as a top-level package. Therefore follows:
https://nixos.org/manual/nixpkgs/stable/#var-stdenv-__structuredAttrs
