From: "Boosted-Bonobo" <Boosted-Bonobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libtorrent-rasterbar: 2_0_x -> 2_1_x
Date: Fri, 11 Sep 2026 19:07:13 +0000
Message-ID: <560248.rc3992539231@nixpkgs.nixlore.dev>
In-Reply-To: <560248.rc3990614671@nixpkgs.nixlore.dev>
References: <560248@nixpkgs.nixlore.dev> <560248.rc3990614671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560248#discussion_r3992539231
X-GitHub-Login: Boosted-Bonobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbittorrent/package.nix b/pkgs/by-name/qb/qbittorrent/package.nix
> @@ -30,6 +31,14 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-K6YnqKHVo+notbjKxnzcN1DEcpAa2KMge4Ov30poEQY=";
>    };
>  
> +  # Remove with the release of version 5.3.0
> +  patches = [
> +    (fetchpatch {

what is the difference between the two?
