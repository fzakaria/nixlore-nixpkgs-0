From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frigate: patch hardcoded path /media/frigate/clips/faces
Date: Thu, 18 Sep 2025 14:04:41 +0000
Message-ID: <443670.rc2359488728@nixpkgs.nixlore.dev>
In-Reply-To: <443670.patch.c9f42f781bcb@nixpkgs.nixlore.dev>
References: <443670@nixpkgs.nixlore.dev> <443670.patch.c9f42f781bcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443670#discussion_r2359488728
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frigate/package.nix b/pkgs/by-name/fr/frigate/package.nix
> @@ -77,6 +77,8 @@ python3Packages.buildPythonApplication rec {
>  
>    patches = [
>      ./constants.patch
> +    # remove this on next release
> +    ./constants-1.patch

Since this is upstream, should `fetchpatch` it instead.
