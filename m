From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] br-laser: fix build with cmake 4
Date: Fri, 10 Oct 2025 08:15:42 +0000
Message-ID: <450422.rc2418875198@nixpkgs.nixlore.dev>
In-Reply-To: <450422.patch.ae7fc6c591a9@nixpkgs.nixlore.dev>
References: <450422@nixpkgs.nixlore.dev> <450422.patch.ae7fc6c591a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450422#discussion_r2418875198
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brlaser/package.nix b/pkgs/by-name/br/brlaser/package.nix
> @@ -18,6 +19,13 @@ stdenv.mkDerivation rec {
>      hash = "sha256-a+TjLmjqBz0b7v6kW1uxh4BGzrYOQ8aMdVo4orZeMT4=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/Owl-Maintain/brlaser/pull/43/commits/c50b645ca9dbd0fbb4dcbb914de0b7efb26c1c9b.patch";

Could you please change the url to the merged commit (i.e. `https://github.com/Owl-Maintain/brlaser/commit/<hash>.patch`), as GH is a bit strange with PR commits and might GC them.
