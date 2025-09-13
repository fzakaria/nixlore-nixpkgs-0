From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhd: 4.8.0.0 -> 4.9.0.0
Date: Sat, 13 Sep 2025 20:31:15 +0000
Message-ID: <440695.rc2346940012@nixpkgs.nixlore.dev>
In-Reply-To: <440695.patch.d3dd1afbf732@nixpkgs.nixlore.dev>
References: <440695@nixpkgs.nixlore.dev> <440695.patch.d3dd1afbf732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440695#discussion_r2346940012
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uh/uhd/package.nix b/pkgs/by-name/uh/uhd/package.nix
> @@ -176,6 +176,10 @@ stdenv.mkDerivation (finalAttrs: {
>        dpdk
>      ];
>  
> +  patches = [
> +    ./fix-pkg-config.patch

@jakobkukla well done for the work and the upstream submitted patch. Next time, Add a comment in the Nix code near the patch to the [PR for upstream](https://github.com/EttusResearch/uhd/pull/872).
