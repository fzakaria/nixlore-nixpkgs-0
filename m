From: "Alwin-Stockinger" <Alwin-Stockinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wb32-dfu-updater: fix broken CMake 4 build
Date: Tue, 07 Oct 2025 20:02:56 +0000
Message-ID: <449615.rc2411761312@nixpkgs.nixlore.dev>
In-Reply-To: <449615.rc2411758313@nixpkgs.nixlore.dev>
References: <449615@nixpkgs.nixlore.dev> <449615.rc2411758313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449615#discussion_r2411761312
X-GitHub-Login: Alwin-Stockinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wb/wb32-dfu-updater/fix-cmake4-build.patch b/pkgs/by-name/wb/wb32-dfu-updater/fix-cmake4-build.patch
> @@ -0,0 +1,7 @@
> +--- a/CMakeLists.txt
> ++++ b/CMakeLists.txt
> +@@ -1,4 +1,4 @@
> +-cmake_minimum_required(VERSION 3.5)

ah thanks didn't see that
