From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libcap_ng: support building python bindings
Date: Mon, 27 Jul 2026 14:17:09 +0000
Message-ID: <546283.rc3658026807@nixpkgs.nixlore.dev>
In-Reply-To: <546283.patch.6432c4c6cc16@nixpkgs.nixlore.dev>
References: <546283@nixpkgs.nixlore.dev> <546283.patch.6432c4c6cc16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546283#discussion_r3658026807
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcap_ng/package.nix b/pkgs/by-name/li/libcap_ng/package.nix
> @@ -28,12 +31,24 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>    nativeBuildInputs = [
>      autoreconfHook
>      pkg-config
>      swig
> +  ]
> +  ++ lib.optionals withPython [
> +    python3Packages.python # m4

m4 checks for that?
