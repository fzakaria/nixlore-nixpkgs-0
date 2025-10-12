From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pingus: unstable-0.7.6.0.20191104 -> 0.7.6-unstable-2025-07-21
Date: Sun, 12 Oct 2025 08:14:20 +0000
Message-ID: <451098.rc2423399375@nixpkgs.nixlore.dev>
In-Reply-To: <451098.patch.2557cfec8c57@nixpkgs.nixlore.dev>
References: <451098@nixpkgs.nixlore.dev> <451098.patch.2557cfec8c57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451098#discussion_r2423399375
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geomcpp/package.nix b/pkgs/by-name/ge/geomcpp/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    echo $version > VERSION
> +  '';
> +
> +  meta = {
> +    description = "Collection of point, size and rect classes";
> +    maintainers = [ lib.maintainers.SchweGELBin ];
> +    platforms = lib.platforms.linux;
> +    license = lib.licenses.free;

Remark: `geomcpp` has no license, only [this statement in one file](https://github.com/Grumbel/geomcpp/blob/282e3710fbe6dacee630391e4af8ffe03181f8a9/mk/cmake/TinyCMMC.cmake#L4), but that's likely not covering the whole package.  I guess `free` is still justified as was part of the pingus repository before, but I feel uneasy about it.
