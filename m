From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] animeko: reinit at 5.2.0
Date: Mon, 17 Nov 2025 16:50:55 +0000
Message-ID: <462560.rc2534827776@nixpkgs.nixlore.dev>
In-Reply-To: <462560.rc2534692385@nixpkgs.nixlore.dev>
References: <462560@nixpkgs.nixlore.dev> <462560.rc2534692385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462560#discussion_r2534827776
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/animeko/package.nix b/pkgs/by-name/an/animeko/package.nix
> @@ -0,0 +1,265 @@
> [...]
> +    libnfs
> +    taglib_1
> +    libdvdnav
> +    flac
> +    libxml2
> +  ];
> +
> +  autoPatchelfIgnoreMissingDeps = [

These libraries are not available in nixpkgs.
