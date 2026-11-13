From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwarf-fortress: 53.16 -> 53.17
Date: Fri, 13 Nov 2026 06:04:51 +0000
Message-ID: <587517.rc4560201639@nixpkgs.nixlore.dev>
In-Reply-To: <587517.patch.4b2c345049fa@nixpkgs.nixlore.dev>
References: <587517@nixpkgs.nixlore.dev> <587517.patch.4b2c345049fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587517#discussion_r4560201639
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dw/dwarf-fortress/game.nix b/pkgs/by-name/dw/dwarf-fortress/game.nix
> @@ -136,12 +137,11 @@ stdenv.mkDerivation {
>      md5sum $exe | awk '{ print $1 }' > $out/hash.md5.orig
>      echo "Original MD5: $(<$out/hash.md5.orig)" >&2
>    ''
> +  # My custom unfucked dwarfort.exe for macOS. Can't use

kinda of a nit, but moving this will mess up git blame and then we won't know who wrote it (easily).

i'd say add `USERNAME: My custom un...`
