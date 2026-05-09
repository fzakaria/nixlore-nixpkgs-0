From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Sat, 09 May 2026 05:17:09 +0000
Message-ID: <514876.rc3212513944@nixpkgs.nixlore.dev>
In-Reply-To: <514876.rc3211692137@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.rc3211692137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3212513944
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
> @@ -0,0 +1,248 @@
> [...]
> +  ])
> +  ++ [
> +    "WGET=yes"
> +  ];
> +
> +  NIX_CFLAGS_COMPILE = "-I${cddlib}/include/cddlib";
> +
> +  enableParallelBuilding = true;

On my machine, I can get a quasi-parallel build.  It's definitely not using as many cores as I'm giving it as often as it probably could (or even most of the time), but some parts of the build do speed up.
