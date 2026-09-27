From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kelbt: init at 0.16
Date: Sun, 27 Sep 2026 15:04:31 +0000
Message-ID: <563910.rc4115823762@nixpkgs.nixlore.dev>
In-Reply-To: <563910.patch.9726ef6b61a8@nixpkgs.nixlore.dev>
References: <563910@nixpkgs.nixlore.dev> <563910.patch.9726ef6b61a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563910#discussion_r4115823762
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/kelbt/package.nix b/pkgs/by-name/ke/kelbt/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "kelbt";
> +  version = "0.16";
> +
> +  src = fetchurl {
> +    url = "https://www.colm.net/files/kelbt/kelbt-${version}.tar.gz";

Can we fetch from a git repository?
