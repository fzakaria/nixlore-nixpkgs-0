From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongodb-ce: 8.3.11 -> 8.3.13
Date: Fri, 16 Oct 2026 14:38:54 +0000
Message-ID: <574863.patch.b82de7d11eef@nixpkgs.nixlore.dev>
In-Reply-To: <574863@nixpkgs.nixlore.dev>
References: <574863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574863/commits/b82de7d11eeff4006e506754fe93c2d10f51c4f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mongodb-ce/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mo/mongodb-ce/package.nix b/pkgs/by-name/mo/mongodb-ce/package.nix
index 428eb1fab7e6..999d4f0fcda7 100644
--- a/pkgs/by-name/mo/mongodb-ce/package.nix
+++ b/pkgs/by-name/mo/mongodb-ce/package.nix
@@ -16,7 +16,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mongodb-ce";
-  version = "8.3.11";
+  version = "8.3.13";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -59,15 +59,15 @@ stdenv.mkDerivation (finalAttrs: {
     sources = {
       "x86_64-linux" = fetchurl {
         url = "https://fastdl.mongodb.org/linux/mongodb-linux-x86_64-ubuntu2404-${finalAttrs.version}.tgz";
-        hash = "sha256-qKpPddwPKmarQhUpuxRSSFIixsmJCbBHqY2QmBw06r4=";
+        hash = "sha256-pVeA7Zu1QQrl6o6MW4gssc2TidponEF9YmWSmtKKH38=";
       };
       "aarch64-linux" = fetchurl {
         url = "https://fastdl.mongodb.org/linux/mongodb-linux-aarch64-ubuntu2404-${finalAttrs.version}.tgz";
-        hash = "sha256-UlQL+x3nrUFVJMalEX1DT82E8k8j49tW5xl36f7Sjy4=";
+        hash = "sha256-aLR9KiABYVcy2SDRQbFpUkvB2qporO71L2HqWr/O9F0=";
       };
       "aarch64-darwin" = fetchurl {
         url = "https://fastdl.mongodb.org/osx/mongodb-macos-arm64-${finalAttrs.version}.tgz";
-        hash = "sha256-tYbDlyiA/N6pBpCm0iwizSYLCXLecXynEMC8d8ZLA54=";
+        hash = "sha256-Giqh7CXAKnFcVbirL+hgxrLdo8rTgqXboaY1xpW28Uc=";
       };
     };
     updateScript =
