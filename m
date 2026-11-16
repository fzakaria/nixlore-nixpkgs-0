From: "Isa" <hi@f2k1.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongodb-ce: 8.3.13 -> 8.3.17
Date: Mon, 16 Nov 2026 20:57:32 +0000
Message-ID: <589171.patch.47fff5c96f9b@nixpkgs.nixlore.dev>
In-Reply-To: <589171@nixpkgs.nixlore.dev>
References: <589171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589171/commits/47fff5c96f9bbe00d08b6911cee22f34d068eae7
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mongodb-ce/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mo/mongodb-ce/package.nix b/pkgs/by-name/mo/mongodb-ce/package.nix
index 999d4f0fcda7..1d05bbb223fb 100644
--- a/pkgs/by-name/mo/mongodb-ce/package.nix
+++ b/pkgs/by-name/mo/mongodb-ce/package.nix
@@ -16,7 +16,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mongodb-ce";
-  version = "8.3.13";
+  version = "8.3.17";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -59,15 +59,15 @@ stdenv.mkDerivation (finalAttrs: {
     sources = {
       "x86_64-linux" = fetchurl {
         url = "https://fastdl.mongodb.org/linux/mongodb-linux-x86_64-ubuntu2404-${finalAttrs.version}.tgz";
-        hash = "sha256-pVeA7Zu1QQrl6o6MW4gssc2TidponEF9YmWSmtKKH38=";
+        hash = "sha256-INMCcoPwhWmslQQrQ9PLUqwcOwkuWvByc6t8iTeK+Po=";
       };
       "aarch64-linux" = fetchurl {
         url = "https://fastdl.mongodb.org/linux/mongodb-linux-aarch64-ubuntu2404-${finalAttrs.version}.tgz";
-        hash = "sha256-aLR9KiABYVcy2SDRQbFpUkvB2qporO71L2HqWr/O9F0=";
+        hash = "sha256-jvmJIFzHiXfwRdPcAiELBJlxJa8++twfCGP8pt5I9qo=";
       };
       "aarch64-darwin" = fetchurl {
         url = "https://fastdl.mongodb.org/osx/mongodb-macos-arm64-${finalAttrs.version}.tgz";
-        hash = "sha256-Giqh7CXAKnFcVbirL+hgxrLdo8rTgqXboaY1xpW28Uc=";
+        hash = "sha256-DXqabs9Jh+LHqBls3bMCuRDLMlqbmiVRADB63HW8K6c=";
       };
     };
     updateScript =
