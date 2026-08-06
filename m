From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] linphonePackages.liblinphone: use BC's fork of zxing-cpp
Date: Thu, 06 Aug 2026 16:16:39 +0000
Message-ID: <549923.patch.b1a9df5125ab@nixpkgs.nixlore.dev>
In-Reply-To: <549923@nixpkgs.nixlore.dev>
References: <549923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549923/commits/b1a9df5125ab5083e73feb43e58bd5db2b540cb8
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/linphone/liblinphone/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/linphone/liblinphone/default.nix b/pkgs/applications/networking/instant-messengers/linphone/liblinphone/default.nix
index 41c7c5239a35..0a3c4b5a33a4 100644
--- a/pkgs/applications/networking/instant-messengers/linphone/liblinphone/default.nix
+++ b/pkgs/applications/networking/instant-messengers/linphone/liblinphone/default.nix
@@ -11,7 +11,7 @@
   python3,
   sqlite,
   xercesc,
-  zxing-cpp,
+  bc-zxing-cpp,
   mkLinphoneDerivation,
 }:
 mkLinphoneDerivation {
@@ -39,7 +39,7 @@ mkLinphoneDerivation {
     libxml2
     sqlite
     xercesc
-    zxing-cpp
+    bc-zxing-cpp
   ];
 
   propagatedBuildInputs = [
