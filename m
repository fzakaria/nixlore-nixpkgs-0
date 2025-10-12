From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pingus: unstable-0.7.6.0.20191104 -> 0.7.6-unstable-2025-07-21
Date: Sun, 12 Oct 2025 08:21:32 +0000
Message-ID: <451098.rc2423401696@nixpkgs.nixlore.dev>
In-Reply-To: <451098.patch.c9e543976052@nixpkgs.nixlore.dev>
References: <451098@nixpkgs.nixlore.dev> <451098.patch.c9e543976052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451098#discussion_r2423401696
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/priocpp/package.nix b/pkgs/by-name/pr/priocpp/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    "-DPRIO_USE_SEXPCPP=OFF"
> +  ];
> +
> +  meta = {
> +    description = "Property I/O for C++";
> +    maintainers = [ lib.maintainers.SchweGELBin ];
> +    platforms = lib.platforms.linux;
> +    license = lib.licenses.free;

Remark: The `priocpp` licenses [seems to be `lgpl3Plus`](https://github.com/Grumbel/priocpp/commit/b229c6ca6e72796cbba0d37df86bd95b6718a47e), this is not 100% clear to me, however, and `free` is certainly also correct.
