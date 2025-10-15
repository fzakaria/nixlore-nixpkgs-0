From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pingus: unstable-0.7.6.0.20191104 -> 0.7.6-unstable-2025-07-21
Date: Wed, 15 Oct 2025 08:13:07 +0000
Message-ID: <451098.rc2431556449@nixpkgs.nixlore.dev>
In-Reply-To: <451098.rc2430894966@nixpkgs.nixlore.dev>
References: <451098@nixpkgs.nixlore.dev> <451098.rc2430894966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451098#discussion_r2431556449
X-GitHub-Login: SchweGELBin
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

Oh, I missed this. I will change this later today.
