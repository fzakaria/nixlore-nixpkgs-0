From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] llvmPackages_{12,13,14,15,16,17}: drop
Date: Mon, 08 Sep 2025 17:30:53 +0000
Message-ID: <440273.rc2330893829@nixpkgs.nixlore.dev>
In-Reply-To: <440273.rc2326754089@nixpkgs.nixlore.dev>
References: <440273@nixpkgs.nixlore.dev> <440273.rc2326754089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273#discussion_r2330893829
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/update.sh b/pkgs/development/compilers/llvm/update.sh
> @@ -20,36 +20,10 @@ sed -Ei \
>  
>  readonly ATTRSET="llvmPackages_$VERSION_MAJOR"
>  
> -if [ "$VERSION_MAJOR" -ge "14" ]; then
> -  readonly SOURCES=(
> -    "llvm.monorepoSrc"
> -  )

You're right — I had missed that I was looking at an `elif`.
