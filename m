From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] jabref: bump to jdk 25
Date: Tue, 04 Nov 2025 11:14:06 +0000
Message-ID: <458428.patch.33708ba1fcbb@nixpkgs.nixlore.dev>
In-Reply-To: <458428@nixpkgs.nixlore.dev>
References: <458428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458428/commits/33708ba1fcbb6ae13a628f995742fc7000fc7688
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jabref/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ja/jabref/package.nix b/pkgs/by-name/ja/jabref/package.nix
index e94423ed57d1..e35decacd0e8 100644
--- a/pkgs/by-name/ja/jabref/package.nix
+++ b/pkgs/by-name/ja/jabref/package.nix
@@ -9,14 +9,14 @@
   xdg-utils,
   gtk3,
   jdk21,
-  openjfx23,
+  openjfx25,
   gradle_8,
   python3,
 }:
 let
   jdk = jdk21.override {
     enableJavaFX = true;
-    openjfx_jdk = openjfx23;
+    openjfx_jdk = openjfx25;
   };
   # "Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0."
   gradle = gradle_8;
