From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luastatus: drop pcre
Date: Sat, 30 May 2026 12:28:48 +0000
Message-ID: <525938.patch.443a0b89d552@nixpkgs.nixlore.dev>
In-Reply-To: <525938@nixpkgs.nixlore.dev>
References: <525938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525938/commits/443a0b89d552c38f6b118175e4ac56759524b408
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luastatus/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/lu/luastatus/package.nix b/pkgs/by-name/lu/luastatus/package.nix
index 1c64f5602cf3..b92aaa6a742f 100644
--- a/pkgs/by-name/lu/luastatus/package.nix
+++ b/pkgs/by-name/lu/luastatus/package.nix
@@ -16,7 +16,6 @@
   libxau,
   libxdmcp,
   pcre2,
-  pcre,
   util-linux,
   libselinux,
   libsepol,
@@ -61,7 +60,6 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     udev
     pcre2
-    pcre
     util-linux
     lua5
     docutils
