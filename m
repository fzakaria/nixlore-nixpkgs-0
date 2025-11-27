From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcp_wrappers: 7.6.q-33 -> 7.6.q-36
Date: Thu, 27 Nov 2025 12:38:10 +0000
Message-ID: <456509.rc2568474582@nixpkgs.nixlore.dev>
In-Reply-To: <456509.rc2568447572@nixpkgs.nixlore.dev>
References: <456509@nixpkgs.nixlore.dev> <456509.rc2568447572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456509#discussion_r2568474582
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tc/tcp_wrappers/package.nix b/pkgs/by-name/tc/tcp_wrappers/package.nix
> @@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
>  
>    debian = fetchurl {
>      url = "mirror://debian/pool/main/t/tcp-wrappers/tcp-wrappers_${version}.debian.tar.xz";

possibly https://salsa.debian.org/md/tcp-wrappers - I agree this would be an improvement but I didn't want to expand the scope of this PR to take that on.
