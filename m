From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Thu, 25 Sep 2025 22:30:40 +0000
Message-ID: <444470.rc2380454937@nixpkgs.nixlore.dev>
In-Reply-To: <444470.rc2378793904@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.rc2378793904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2380454937
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/cygwin/newlib-cygwin/default.nix b/pkgs/os-specific/cygwin/newlib-cygwin/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +    "out"
> +    "bin"
> +    "dev"
> +    "man"
> +  ];
> +
> +  patches =
> +    newlib-cygwin-headers.patches

I've merged default.nix and headers.nix for cygwin and w32api.
