From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender-oneapi: init
Date: Tue, 14 Jul 2026 18:55:41 +0000
Message-ID: <541907.rc3581821361@nixpkgs.nixlore.dev>
In-Reply-To: <541907.patch.5a4b81602a89@nixpkgs.nixlore.dev>
References: <541907@nixpkgs.nixlore.dev> <541907.patch.5a4b81602a89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541907#discussion_r3581821361
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
> @@ -83,10 +83,20 @@
>    waylandSupport ? stdenv.hostPlatform.isLinux,
>    zlib,
>    zstd,
> +  level-zero,
> +  intel-compute-runtime,
> +  intel-llvm,
> +  oneapiSupport ? false,

It’s draft so this is fine, but please keep such things alphabetized 🙂
