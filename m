From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pingus: unstable-0.7.6.0.20191104 -> 0.7.6-unstable-2025-07-21
Date: Wed, 15 Oct 2025 01:30:20 +0000
Message-ID: <451098.rc2430890387@nixpkgs.nixlore.dev>
In-Reply-To: <451098.rc2423399375@nixpkgs.nixlore.dev>
References: <451098@nixpkgs.nixlore.dev> <451098.rc2423399375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451098#discussion_r2430890387
X-GitHub-Login: 7c6f434c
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

It is a collection of headers and headers have a free licence too.
