From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cgit: migrate to by-name, switch to hash
Date: Mon, 06 Apr 2026 19:58:41 +0000
Message-ID: <507324.rc3041400705@nixpkgs.nixlore.dev>
In-Reply-To: <507324.patch.ead688b1cf23@nixpkgs.nixlore.dev>
References: <507324@nixpkgs.nixlore.dev> <507324.patch.ead688b1cf23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507324#discussion_r3041400705
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cg/cgit/package.nix b/pkgs/by-name/cg/cgit/package.nix
> @@ -29,15 +29,15 @@ stdenv.mkDerivation {
>  
>    src = fetchurl {
>      url = "https://git.zx2c4.com/cgit/snapshot/cgit-1.2.3.tar.xz";
> -    sha256 = "193d990ym10qlslk0p8mjwp2j6rhqa7fq0y1iff65lvbyv914pss";

Upstream publishes sha256 hashes in base16 format, so it's useful to be able to directly use them here (and textually compare). This feature is not deprecated, so it's fine to keep using it.
