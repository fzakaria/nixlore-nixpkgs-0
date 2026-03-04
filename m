From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nootka: Add updateScript and other clean ups
Date: Wed, 04 Mar 2026 17:42:15 +0000
Message-ID: <486624.rc2885174979@nixpkgs.nixlore.dev>
In-Reply-To: <486624.patch.76d6b891b830@nixpkgs.nixlore.dev>
References: <486624@nixpkgs.nixlore.dev> <486624.patch.76d6b891b830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486624#discussion_r2885174979
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nootka/package.nix b/pkgs/by-name/no/nootka/package.nix
> @@ -47,16 +50,18 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    postPatch = ''
>      substituteInPlace CMakeLists.txt \
> -      --replace-fail "cmake_minimum_required(VERSION 3.1.0)" "cmake_minimum_required(VERSION 3.10)"
> +      --replace-fail "cmake_minimum_required(VERSION 3.1.0)" "cmake_minimum_required(VERSION 3.16.0)" # from https://github.com/SeeLook/nootka/commit/0789ac41de64f5cb4392623217ecc3a8d7acf936

The package builds fine actually: https://hydra.nixos.org/job/nixos/unstable/nixpkgs.nootka.x86_64-linux. Is this really needed?
