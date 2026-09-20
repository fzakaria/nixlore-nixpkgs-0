From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: 2026.04.0+526 -> 2026.09.0+174
Date: Sun, 20 Sep 2026 01:33:37 +0000
Message-ID: <562575.rc4055586188@nixpkgs.nixlore.dev>
In-Reply-To: <562575.patch.fa5c1aa8e346@nixpkgs.nixlore.dev>
References: <562575@nixpkgs.nixlore.dev> <562575.patch.fa5c1aa8e346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562575#discussion_r4055586188
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rstudio/package.nix b/pkgs/by-name/rs/rstudio/package.nix
> @@ -210,9 +216,6 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    patches = [
> -    # Partly taken from https://github.com/rstudio/rstudio/pull/17470
> -    ./electron-41.patch

should the file also be deleted?
