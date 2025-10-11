From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] swiftPackages.*: 5.8 -> 5.10.1
Date: Sat, 11 Oct 2025 20:55:52 +0000
Message-ID: <447292.rc2423129278@nixpkgs.nixlore.dev>
In-Reply-To: <447292.patch.12231abbaf94@nixpkgs.nixlore.dev>
References: <447292@nixpkgs.nixlore.dev> <447292.patch.12231abbaf94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447292#discussion_r2423129278
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/compiler/patches/clang-purity.patch b/pkgs/development/compilers/swift/compiler/patches/clang-purity.patch
> @@ -1,28 +1,18 @@
> -From 4add81bba40dcec62c4ea4481be8e35ac53e89d8 Mon Sep 17 00:00:00 2001
> -From: Will Dietz <w@wdtz.org>
> -Date: Thu, 18 May 2017 11:56:12 -0500
> -Subject: [PATCH] "purity" patch for 5.0
> +[PATCH] "purity" patch for 5.0

Might be nice to keep the original attribution here, though there’s *probably* not any licensing issue since this isn’t in a copyright line and the patch is trivial. (Commit message typo if you do that: “longner”.)
