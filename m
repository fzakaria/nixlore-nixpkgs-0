From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] root: make rootcint and genreflex available again
Date: Tue, 02 Sep 2025 15:48:15 +0000
Message-ID: <437927.rc2316501233@nixpkgs.nixlore.dev>
In-Reply-To: <437927.patch.2d6a109cefef@nixpkgs.nixlore.dev>
References: <437927@nixpkgs.nixlore.dev> <437927.patch.2d6a109cefef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437927#discussion_r2316501233
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/root/package.nix b/pkgs/by-name/ro/root/package.nix
> @@ -135,6 +135,8 @@ stdenv.mkDerivation rec {
>        hash = "sha256-D7LZWJnGF9DtKcM8EF3KILU81cqTcZolW+HMe3fmXTw=";
>        revert = true;
>      })
> +    # Will also be integrated to ROOT 6.38.00
> +    ./Build-rootcint-and-genreflex-as-separate-targets.patch

Please use `fetchpatch2`, it should be fine to refer to a commit within unmerged upstream PR by sha.
