From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaitai-struct-cpp-stl-runtime: init at 0.11
Date: Tue, 21 Oct 2025 21:36:44 +0000
Message-ID: <454243.rc2449768113@nixpkgs.nixlore.dev>
In-Reply-To: <454243.rc2449678014@nixpkgs.nixlore.dev>
References: <454243@nixpkgs.nixlore.dev> <454243.rc2449678014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454243#discussion_r2449768113
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kaitai-struct-cpp-stl-runtime/package.nix b/pkgs/by-name/ka/kaitai-struct-cpp-stl-runtime/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    gtest
> +    zlib.dev
> +    copyPkgconfigItems
> +  ];
> +
> +  pkgconfigItems = [

pkgconfig is an output artifact for other things to consume.
I think stdenv.mkDerivation when cmake is present detects cmake and builds correctly.
