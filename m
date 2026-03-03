From: "mryel00" <mryel00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pihole-ftl: fix build
Date: Tue, 03 Mar 2026 11:13:55 +0000
Message-ID: <495363.rc2877656094@nixpkgs.nixlore.dev>
In-Reply-To: <495363.patch.cd869b7f02b0@nixpkgs.nixlore.dev>
References: <495363@nixpkgs.nixlore.dev> <495363.patch.cd869b7f02b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495363#discussion_r2877656094
X-GitHub-Login: mryel00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pihole-ftl/package.nix b/pkgs/by-name/pi/pihole-ftl/package.nix
> @@ -26,11 +27,6 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-OpbBd+HS/gwcWNe/6VB3glout1sifJ8o5EnKuXfyZ/o=";
>    };
>  
> -  patches = [
> -    # https://github.com/pi-hole/FTL/pull/2610: Fix authentication redirect when webhome is /
> -    ./disable-redirect-root.patch

You remove this patch, so you should delete the corresponding file too
