From: "BugsAplenty" <BugsAplenty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libserial: init at 1.0.0-unstable-2025-09-02
Date: Sun, 22 Nov 2026 02:16:44 +0000
Message-ID: <570031.rc4656170491@nixpkgs.nixlore.dev>
In-Reply-To: <570031.rc4585178892@nixpkgs.nixlore.dev>
References: <570031@nixpkgs.nixlore.dev> <570031.rc4585178892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570031#discussion_r4656170491
X-GitHub-Login: BugsAplenty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libserial/cmake-deps.patch b/pkgs/by-name/li/libserial/cmake-deps.patch
> @@ -0,0 +1,77 @@
> +--- a/CMakeLists.txt	2026-11-03 21:11:33.034205545 -0500
> ++++ b/CMakeLists.txt	2026-11-03 21:11:33.038035938 -0500
> +@@ -42,10 +42,6 @@
> + # be set before call to FIND_PACKAGE(Threads).
> + #
> + SET(THREADS_HAVE_PTHREAD_ARG 1)
> +-FIND_PACKAGE(Doxygen REQUIRED)

I have since transitioned to a more recent revision of the package. Description has been updated and these patches are no longer required.
