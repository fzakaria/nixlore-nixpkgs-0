From: "Pascal Jungblut" <mail@pascalj.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] cemu: update fmt
Date: Sun, 21 Sep 2025 09:36:43 +0000
Message-ID: <444918.patch.2e9718a5ddc4@nixpkgs.nixlore.dev>
In-Reply-To: <444918@nixpkgs.nixlore.dev>
References: <444918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444918/commits/2e9718a5ddc481926a3276d7e90c6e5c9604b8bd
X-GitHub-Login: pascalj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cemu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ce/cemu/package.nix b/pkgs/by-name/ce/cemu/package.nix
index 6d8efb1d6395..575e875ee4d2 100644
--- a/pkgs/by-name/ce/cemu/package.nix
+++ b/pkgs/by-name/ce/cemu/package.nix
@@ -8,7 +8,7 @@
   curl,
   fetchFromGitHub,
   fetchpatch2,
-  fmt_9,
+  fmt,
   gamemode,
   glm,
   glslang,
@@ -90,7 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
     boost
     cubeb
     curl
-    fmt_9
+    fmt
     glm
     glslang
     gtk3
