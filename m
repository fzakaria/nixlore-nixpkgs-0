From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {skalib, nsss}: support pkg-config
Date: Fri, 26 Dec 2025 15:04:48 +0000
Message-ID: <465064.rc2648351162@nixpkgs.nixlore.dev>
In-Reply-To: <465064.patch.2a385b07b394@nixpkgs.nixlore.dev>
References: <465064@nixpkgs.nixlore.dev> <465064.patch.2a385b07b394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465064#discussion_r2648351162
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/skaware-packages/nsss/default.nix b/pkgs/development/skaware-packages/nsss/default.nix
> @@ -7,16 +12,29 @@ skawarePackages.buildPackage {
> [...]
>    description = "Implementation of a subset of the pwd.h, group.h and shadow.h family of functions";
>  
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  propagatedBuildInputs = [
> +    skalibs

Bit surprising.  Why propagated?
