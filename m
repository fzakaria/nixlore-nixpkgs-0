From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.kf5gpgmepp: fix build with cmake 4
Date: Sat, 25 Oct 2025 15:46:38 +0000
Message-ID: <455245.rc2462918656@nixpkgs.nixlore.dev>
In-Reply-To: <455245.rc2462914448@nixpkgs.nixlore.dev>
References: <455245@nixpkgs.nixlore.dev> <455245.rc2462914448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455245#discussion_r2462918656
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kf5gpgmepp/cmake-minimum-required.patch b/pkgs/development/libraries/kf5gpgmepp/cmake-minimum-required.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/CMakeLists.txt
> ++++ b/CMakeLists.txt
> +@@ -1,6 +1,6 @@
> +-cmake_minimum_required(VERSION 2.8.12)
> ++cmake_minimum_required(VERSION 3.10)
> + 
> +-project(Gpgmepp)
> ++project(Gpgmepp VERSION 16.08.3)

@mdaniels5757 the [source repository](https://invent.kde.org/unmaintained/gpgmepp) is archived and was last updated in 2017, but fair point; I've pushed a different approach that avoids this issue.
