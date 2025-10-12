From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pingus: unstable-0.7.6.0.20191104 -> 0.7.6-unstable-2025-07-21
Date: Sun, 12 Oct 2025 08:12:54 +0000
Message-ID: <451098.rc2423398882@nixpkgs.nixlore.dev>
In-Reply-To: <451098.patch.acba1fa119ff@nixpkgs.nixlore.dev>
References: <451098@nixpkgs.nixlore.dev> <451098.patch.acba1fa119ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451098#discussion_r2423398882
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argpp/package.nix b/pkgs/by-name/ar/argpp/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +      --replace-fail "cmake_minimum_required(VERSION 3.0)" "cmake_minimum_required(VERSION 3.10)"
> +  '';
> +
> +  meta = {
> +    description = "Argument Parser for C++";
> +    maintainers = [ lib.maintainers.SchweGELBin ];
> +    platforms = lib.platforms.linux;
> +    license = lib.licenses.free;

Remark: `argpp` has no explicitly stated license, but [some of its](https://github.com/Grumbel/argpp/blob/9e1d54f8ed20af0aa5857e6653ab605b2ab63d5c/src/parser.cpp#L4) [source files](https://github.com/Grumbel/argpp/blob/9e1d54f8ed20af0aa5857e6653ab605b2ab63d5c/test/argpp_test.cpp#L4) say `gpl3Plus`, so `free` is alright, as `gpl3Plus` would probably be.
