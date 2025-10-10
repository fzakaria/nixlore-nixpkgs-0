From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superTuxKart: fix build against cmake 4
Date: Fri, 10 Oct 2025 09:20:00 +0000
Message-ID: <449358.rc2419048548@nixpkgs.nixlore.dev>
In-Reply-To: <449358.rc2411716665@nixpkgs.nixlore.dev>
References: <449358@nixpkgs.nixlore.dev> <449358.rc2411716665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449358#discussion_r2419048548
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/superTuxKart/package.nix b/pkgs/by-name/su/superTuxKart/package.nix
> @@ -76,6 +77,20 @@ stdenv.mkDerivation rec {
>      hash = "sha256-gqdaVvgNfCN40ZO/9y8+vTeIJPSq6udKxYZ/MAi4ZMM=";
>    };
>  
> +  patches = [
> +    # upstreamed patches required to build against cmake 4.0; remove with next release update.
> +    (fetchpatch2 {

updated to use `fetchpatch` 👍
