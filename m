From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlitebrowser: use qscintilla from nixpkgs
Date: Tue, 05 Aug 2025 16:34:35 +0000
Message-ID: <428604.rc2254806011@nixpkgs.nixlore.dev>
In-Reply-To: <428604.rc2248231082@nixpkgs.nixlore.dev>
References: <428604@nixpkgs.nixlore.dev> <428604.rc2248231082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428604#discussion_r2254806011
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlitebrowser/package.nix b/pkgs/by-name/sq/sqlitebrowser/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  pkg-config,
> +  libsForQt5,
> +  sqlcipher,
> +}:
> +
> +let
> +  # upstream has adopted qt6, but no released version supports it
> +  qt' = libsForQt5;

Yes, but that only gives us the qt5 distribution and not the packages scoped under it. Just like the difference between `qt6` and `qt6Packages`.
