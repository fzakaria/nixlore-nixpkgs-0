From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imhex: fix build
Date: Fri, 14 Nov 2025 04:57:02 +0000
Message-ID: <461461.patch.c789c697d524@nixpkgs.nixlore.dev>
In-Reply-To: <461461@nixpkgs.nixlore.dev>
References: <461461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461461/commits/c789c697d524fa148266b224a74d9e39e69736a1
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imhex/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/imhex/package.nix b/pkgs/by-name/im/imhex/package.nix
index 1ee656cdc5c5..794dbf6a60ae 100644
--- a/pkgs/by-name/im/imhex/package.nix
+++ b/pkgs/by-name/im/imhex/package.nix
@@ -17,7 +17,7 @@
   python3,
   jansson,
   curl,
-  fmt,
+  fmt_11,
   nlohmann_json,
   yara,
   rsync,
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     curl
     dbus
     file
-    fmt
+    fmt_11
     glfw3
     gtk3
     jansson
