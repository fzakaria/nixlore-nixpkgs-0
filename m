From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pingus: unstable-0.7.6.0.20191104 -> 0.7.6-unstable-2025-07-21
Date: Wed, 15 Oct 2025 01:35:12 +0000
Message-ID: <451098.rc2430894966@nixpkgs.nixlore.dev>
In-Reply-To: <451098.patch.999175c16895@nixpkgs.nixlore.dev>
References: <451098@nixpkgs.nixlore.dev> <451098.patch.999175c16895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451098#discussion_r2430894966
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdgcpp/package.nix b/pkgs/by-name/xd/xdgcpp/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = "e2c40c081e2ee2d315d1d0b3ae5981d5fd77260e";
> +    sha256 = "sha256-eujYRUw8UpDFgEvjHUPsJ/QJN+A+hzcebfgteM9kvXM=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = {
> +    description = "Argument Parser for C++";

It's XDG implementation, no?
