From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.aotriton: 0.11.1b -> 0.12b (fix rocm torch builds)
Date: Sat, 12 Sep 2026 16:55:01 +0000
Message-ID: <562330.rc3996910704@nixpkgs.nixlore.dev>
In-Reply-To: <562330.rc3991361070@nixpkgs.nixlore.dev>
References: <562330@nixpkgs.nixlore.dev> <562330.rc3991361070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562330#discussion_r3996910704
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/aotriton/aiter-no-git-checkout.patch b/pkgs/development/rocm-modules/aotriton/aiter-no-git-checkout.patch
> @@ -0,0 +1,102 @@
> +diff --git a/v3src/CMakeLists.txt b/v3src/CMakeLists.txt

Code below tries a few different versions of manually checking out a repository at a specific tag. Instead that code is in the `postFetch` of the base src.
