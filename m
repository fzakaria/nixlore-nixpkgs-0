From: "mugiwarix" <mugiwarix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] palera1n: init at 2.2.1-unstable-2026-01-17
Date: Sat, 21 Mar 2026 16:23:17 +0000
Message-ID: <499940.rc2969770542@nixpkgs.nixlore.dev>
In-Reply-To: <499940.rc2937572741@nixpkgs.nixlore.dev>
References: <499940@nixpkgs.nixlore.dev> <499940.rc2937572741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499940#discussion_r2969770542
X-GitHub-Login: mugiwarix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/palera1n/package.nix b/pkgs/by-name/pa/palera1n/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +    sha256 = "sha256-UxVNh1lM9nxWZZ8kVH8bW7Uzb4TqWMLULyWnst+BqWQ=";
> +  };
> +  kpf = fetchurl {
> +    url = "https://cdn.nickchan.lol/palera1n/artifacts/kpf/iOS15/checkra1n-kpf-pongo";
> +    sha256 = "sha256-EWKaBuDXYzED5AcdJglhnenVJTQNvACMps8K10l7wRg=";
> +  };
> +  ramdisk = fetchurl {
> +    url = "https://cdn.nickchan.lol/palera1n/c-rewrite/deps/ramdisk.dmg";

Technically you can build these CDN files by compiling https://github.com/palera1n/jbinit and so you have a pinned "version". However, currently https://github.com/palera1n/palera1n Makefile always download deps from the CDN. I could make a nixpkgs pull request for jbinit and then make palera1n depending on it, however I guess this would differ too much from the original repo behavior. What do you think?
