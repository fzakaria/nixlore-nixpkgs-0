From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eiffel-studio-bin: init into 19.05
Date: Sun, 31 Aug 2025 19:26:33 +0000
Message-ID: <438978.rc2312597851@nixpkgs.nixlore.dev>
In-Reply-To: <438978.patch.beb06d518ee4@nixpkgs.nixlore.dev>
References: <438978@nixpkgs.nixlore.dev> <438978.patch.beb06d518ee4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438978#discussion_r2312597851
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eiffel-studio-bin/package.nix b/pkgs/by-name/ei/eiffel-studio-bin/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    makeWrapper
> +    xorg.libXtst
> +  ];
> +
> +  buildInputs = [
> +    gnumake
> +    gcc
> +  ];

if you use them just to include in the executables' PATH, you don't need them in buildInputs
