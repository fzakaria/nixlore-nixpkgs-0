From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lessc: 4.2.2 -> 4.6.3
Date: Sun, 05 Apr 2026 04:52:49 +0000
Message-ID: <490440.rc3036406375@nixpkgs.nixlore.dev>
In-Reply-To: <490440.patch.fd419db8f863@nixpkgs.nixlore.dev>
References: <490440@nixpkgs.nixlore.dev> <490440.patch.fd419db8f863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490440#discussion_r3036406375
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lessc/package.nix b/pkgs/by-name/le/lessc/package.nix
> @@ -10,27 +14,56 @@
>    lessc,
>  }:
>  
> -buildNpmPackage rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "lessc";
> -  version = "4.2.2";
> +  version = "4.5.1";

could you bump to [v4.6.3](https://github.com/less/less.js/releases/tag/v4.6.3)?
