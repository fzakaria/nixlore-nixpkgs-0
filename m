From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Fri, 08 May 2026 22:29:29 +0000
Message-ID: <514876.rc3211692137@nixpkgs.nixlore.dev>
In-Reply-To: <514876.patch.12538cf64146@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.patch.12538cf64146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3211692137
X-GitHub-Login: alejo7797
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

This is probably an upstream issue, but does this work on your end? I don't see more than one core on my CPU getting used.

(When I used CMake instead of Autotools this was not an issue.)
