From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nengo-gui: 0.4.9 -> 0.6.0
Date: Fri, 04 Dec 2026 11:21:40 +0000
Message-ID: <596543.rc4799119770@nixpkgs.nixlore.dev>
In-Reply-To: <596543.patch.05befbb9c2ee@nixpkgs.nixlore.dev>
References: <596543@nixpkgs.nixlore.dev> <596543.patch.05befbb9c2ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596543#discussion_r4799119770
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nengo-gui/package.nix b/pkgs/by-name/ne/nengo-gui/package.nix
> @@ -4,16 +4,16 @@
> [...]
>    format = "setuptools";
>  
>    src = fetchFromGitHub {
>      owner = "nengo";
>      repo = "nengo-gui";
> -    tag = "v${version}";
>      sha256 = "sha256-aBi4roe9pqPmpbW5zrbDoIvyH5mTKgIzL2O5j1+VBMY=";
> +    tag = "v${finalAttrs.version}";

Why?? Always keep the hash at the end of the `src` arguments...
