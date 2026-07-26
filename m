From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.inline-snapshot: 0.34.2 -> 0.36.0
Date: Sun, 26 Jul 2026 18:32:50 +0000
Message-ID: <543695.rc3653148017@nixpkgs.nixlore.dev>
In-Reply-To: <543695.rc3615525249@nixpkgs.nixlore.dev>
References: <543695@nixpkgs.nixlore.dev> <543695.rc3615525249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543695#discussion_r3653148017
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/inline-snapshot/default.nix b/pkgs/development/python-modules/inline-snapshot/default.nix
> @@ -19,18 +22,27 @@
>    typing-extensions,
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    pname = "inline-snapshot";
> -  version = "0.34.2";
> +  version = "0.35.0";

done
