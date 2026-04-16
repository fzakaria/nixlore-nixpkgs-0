From: "Pascal Jungblut" <mail@pascalj.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] imhex: move to default fmt
Date: Thu, 16 Apr 2026 19:11:07 +0000
Message-ID: <510690.patch.665e76eeaba5@nixpkgs.nixlore.dev>
In-Reply-To: <510690@nixpkgs.nixlore.dev>
References: <510690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510690/commits/665e76eeaba5e9947af36b98d700543c148c2cda
X-GitHub-Login: pascalj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imhex/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/imhex/package.nix b/pkgs/by-name/im/imhex/package.nix
index bc563ca95895..dc09ec7cf6b6 100644
--- a/pkgs/by-name/im/imhex/package.nix
+++ b/pkgs/by-name/im/imhex/package.nix
@@ -17,7 +17,7 @@
   python3,
   jansson,
   curl,
-  fmt_11,
+  fmt,
   nlohmann_json,
   yara,
   nix-update-script,
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     curl
     dbus
     file
-    fmt_11
+    fmt
     glfw3
     gtk3
     jansson
