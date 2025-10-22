From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaitai-struct-cpp-stl-runtime: init at 0.11
Date: Wed, 22 Oct 2025 15:57:11 +0000
Message-ID: <454243.rc2452582912@nixpkgs.nixlore.dev>
In-Reply-To: <454243.rc2451966571@nixpkgs.nixlore.dev>
References: <454243@nixpkgs.nixlore.dev> <454243.rc2451966571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454243#discussion_r2452582912
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kaitai-struct-cpp-stl-runtime/package.nix b/pkgs/by-name/ka/kaitai-struct-cpp-stl-runtime/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    cmake
> +    gtest
> +    zlib.dev
> +    copyPkgconfigItems
> +  ];
> +
> +  pkgconfigItems = [
> +    (makePkgconfigItem rec {

wow didn't know about this.
