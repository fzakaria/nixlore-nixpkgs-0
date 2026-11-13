From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwarf-fortress: 53.16 -> 53.17
Date: Fri, 13 Nov 2026 06:08:00 +0000
Message-ID: <587517.rc4560220208@nixpkgs.nixlore.dev>
In-Reply-To: <587517.rc4560201639@nixpkgs.nixlore.dev>
References: <587517@nixpkgs.nixlore.dev> <587517.rc4560201639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587517#discussion_r4560220208
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dw/dwarf-fortress/game.nix b/pkgs/by-name/dw/dwarf-fortress/game.nix
> @@ -136,12 +137,11 @@ stdenv.mkDerivation {
>      md5sum $exe | awk '{ print $1 }' > $out/hash.md5.orig
>      echo "Original MD5: $(<$out/hash.md5.orig)" >&2
>    ''
> +  # My custom unfucked dwarfort.exe for macOS. Can't use

oh, good call. Hmmmm, I have no idea who "my" is here, it wasn't mine...
