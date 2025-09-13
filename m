From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: build with --enable-default-pie configure option
Date: Sat, 13 Sep 2025 16:49:14 +0000
Message-ID: <439314.rc2346833702@nixpkgs.nixlore.dev>
In-Reply-To: <439314.rc2337484843@nixpkgs.nixlore.dev>
References: <439314@nixpkgs.nixlore.dev> <439314.rc2337484843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439314#discussion_r2346833702
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
> @@ -19,6 +19,7 @@
>    cargo,
>    staticCompiler ? false,
>    enableShared ? stdenv.targetPlatform.hasSharedLibraries,
> +  enableDefaultPie ? stdenv.targetPlatform.hasSharedLibraries,

So then should we set this to unconditionally default on?
