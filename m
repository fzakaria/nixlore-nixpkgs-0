From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omp: 18.5.1 -> 18.6.2
Date: Mon, 05 Oct 2026 16:16:24 +0000
Message-ID: <570546.rc4186203671@nixpkgs.nixlore.dev>
In-Reply-To: <570546.patch.ef1505f8afbd@nixpkgs.nixlore.dev>
References: <570546@nixpkgs.nixlore.dev> <570546.patch.ef1505f8afbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570546#discussion_r4186203671
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
> @@ -32,7 +32,7 @@ let
>  in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "omp";
> -  version = "18.5.1";
> +  version = "18.6.2";

where did you get this version

latest is only 18.6.1

https://github.com/can1357/oh-my-pi/releases/latest
