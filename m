From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] lomiri.*: Fix CMake 4 compat
Date: Tue, 14 Oct 2025 19:22:13 +0000
Message-ID: <450821.rc2430194450@nixpkgs.nixlore.dev>
In-Reply-To: <450821.r3337077725@nixpkgs.nixlore.dev>
References: <450821@nixpkgs.nixlore.dev> <450821.r3337077725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450821#discussion_r2430194450
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/development/trust-store/1003-CMakeLists.txt-Bump-minimum-version-to-3.10.patch b/pkgs/desktops/lomiri/development/trust-store/1003-CMakeLists.txt-Bump-minimum-version-to-3.10.patch
> @@ -0,0 +1,25 @@
> [...]
> +
> +diff --git a/CMakeLists.txt b/CMakeLists.txt
> +index 371d4d9..e277ad4 100644
> +--- a/CMakeLists.txt
> ++++ b/CMakeLists.txt
> +@@ -1,4 +1,4 @@
> +-cmake_minimum_required(VERSION 3.5)
> ++cmake_minimum_required(VERSION 3.10)

Not strictly necessary, but considering 3.5 is on the chopping block, this is an okay thing to do while we are here.
