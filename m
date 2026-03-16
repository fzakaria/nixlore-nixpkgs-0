From: "alexandru0-dev" <alexandru0-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] palera1n: init at 2.2.1-unstable-2026-01-17
Date: Mon, 16 Mar 2026 00:02:54 +0000
Message-ID: <499940.rc2937572741@nixpkgs.nixlore.dev>
In-Reply-To: <499940.patch.6e6d96e05170@nixpkgs.nixlore.dev>
References: <499940@nixpkgs.nixlore.dev> <499940.patch.6e6d96e05170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499940#discussion_r2937572741
X-GitHub-Login: alexandru0-dev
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

is this pinned/fixed?
