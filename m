From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.kf5gpgmepp: fix build with cmake 4
Date: Sat, 25 Oct 2025 16:27:49 +0000
Message-ID: <455245.rc2462933189@nixpkgs.nixlore.dev>
In-Reply-To: <455245.rc2462914448@nixpkgs.nixlore.dev>
References: <455245@nixpkgs.nixlore.dev> <455245.rc2462914448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455245#discussion_r2462933189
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

Oh I have no idea; I'm still a novice Nixpkgs contributor, so I don't know what is the policy for dropping packages (I just opened this PR to try to help out with #445447). That sounds pretty reasonable to me, though.
