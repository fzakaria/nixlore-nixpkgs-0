From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opendal: 0.46.0 -> 0.47.12
Date: Thu, 05 Nov 2026 08:00:24 +0000
Message-ID: <567447.rc4477950978@nixpkgs.nixlore.dev>
In-Reply-To: <567447.rc4177631116@nixpkgs.nixlore.dev>
References: <567447@nixpkgs.nixlore.dev> <567447.rc4177631116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567447#discussion_r4477950978
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opendal/default.nix b/pkgs/development/python-modules/opendal/default.nix
> @@ -11,24 +11,28 @@
> [...]
>    pname = "opendal";
> -  version = "0.46.0";
> +  version = "0.47.10";
> +  # The OpenDAL core and Python bindings use independent versions.
> +  coreVersion = "0.59.3";
> +  hash = "sha256-pve2LwMtgfdRjC363eDp7Zz5YR09M3zHYBRgbDuDkKk=";
> +  cargoLockFile = ./Cargo.lock;
>    pyproject = true;

I removed this since, it is no longer required for Python packages I believe.
