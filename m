From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Thu, 25 Sep 2025 14:36:16 +0000
Message-ID: <444470.rc2379391127@nixpkgs.nixlore.dev>
In-Reply-To: <444470.rc2378793904@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.rc2378793904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2379391127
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

Yeah, that's probably a good idea for this and w32api.  It looks like it started this way because it was based on mingw-w64/{default,headers}.nix.
