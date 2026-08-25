From: "Ernest Guillem" <52748008+ernestguillem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] segger-jlink: 952 -> 970
Date: Tue, 25 Aug 2026 09:55:07 +0000
Message-ID: <556357.patch.92b3fe0ba237@nixpkgs.nixlore.dev>
In-Reply-To: <556357@nixpkgs.nixlore.dev>
References: <556357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556357/commits/92b3fe0ba23710ba3825a7ec733595e2364265a5
X-GitHub-Login: ernestguillem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/segger-jlink/source.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/se/segger-jlink/source.nix b/pkgs/by-name/se/segger-jlink/source.nix
index cef0a92ab1fd..87068d8e7dae 100644
--- a/pkgs/by-name/se/segger-jlink/source.nix
+++ b/pkgs/by-name/se/segger-jlink/source.nix
@@ -1,33 +1,33 @@
 {
-  version = "952";
+  version = "970";
   x86_64-linux = {
     os = "Linux";
     name = "x86_64";
     ext = "tgz";
-    hash = "sha256-Nhsu/5RX/c/uSVw9im0K204TjOvm4B7zKFILOmGG7w8=";
+    hash = "sha256-oYDvdsSIw/rlM/foZRUuD/0TzvONOtQL5fr3XmJkowI=";
   };
   i686-linux = {
     os = "Linux";
     name = "i386";
     ext = "tgz";
-    hash = "sha256-4nxRdHjX2iU+v4yE3nhPT1BV/edEmOgV7itmWukWRyw=";
+    hash = "sha256-CyazbUsfjXsSFIvM5Nw1zvDdaiLec+4pPkbXixuQkpg=";
   };
   aarch64-linux = {
     os = "Linux";
     name = "arm64";
     ext = "tgz";
-    hash = "sha256-MFBQpgtE9PA6sXbQV+YOEavvB2vtZ9NOP59EhccLWHw=";
+    hash = "sha256-nkM7QzYMu8Zs85/AFUGHySXK2isFhZghSxeLFRRPaRA=";
   };
   armv7l-linux = {
     os = "Linux";
     name = "arm";
     ext = "tgz";
-    hash = "sha256-KoSgRi8+EQakf+IF5jUx9OWha9cQWbFBC5Rn1Awy9zg=";
+    hash = "sha256-rXvdkXZj4WQwvxmX+ArkMcjdaytPDcwcQ15nvwg2gW0=";
   };
   aarch64-darwin = {
     os = "MacOSX";
     name = "arm64";
     ext = "pkg";
-    hash = "sha256-uglfWXxoKC4yZ/2N4LUFp6ZZin//yWkdtO6LyFv/MkE=";
+    hash = "sha256-hUsQ57PjKAXj/fY5J0QA633qKO79MjTcjMLLJxz2XlI=";
   };
 }
