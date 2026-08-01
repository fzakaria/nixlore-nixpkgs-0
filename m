From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] itd: 1.1.0 -> 1.1.1
Date: Sat, 01 Aug 2026 12:36:02 +0000
Message-ID: <548075.patch.ac233f79e372@nixpkgs.nixlore.dev>
In-Reply-To: <548075@nixpkgs.nixlore.dev>
References: <548075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548075/commits/ac233f79e3727dc4623391d5bb01ac46b597deb7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/it/itd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/it/itd/package.nix b/pkgs/by-name/it/itd/package.nix
index 7c9742c8ea1e..e07027b2460b 100644
--- a/pkgs/by-name/it/itd/package.nix
+++ b/pkgs/by-name/it/itd/package.nix
@@ -6,7 +6,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "itd";
-  version = "1.1.0";
+  version = "1.1.1";
 
   # https://gitea.elara.ws/Elara6331/itd/tags
   src = fetchFromGitea {
@@ -14,10 +14,10 @@ buildGoModule (finalAttrs: {
     owner = "Elara6331";
     repo = "itd";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-95/9Qy0HhrX+ORuv6g1T4/Eq1hf539lYG5fTkLeY6B0=";
+    hash = "sha256-Q7UyuokwRZJU84IdsPcSFigiMr6OWye1OnwtclNCs7k=";
   };
 
-  vendorHash = "sha256-ZkAxNs4yDUFBhhmIRtzxQlEQtsa/BTuHy0g3taFcrMM=";
+  vendorHash = "sha256-EfsvgjSX3FLJe0b97DSwTkQKJ67MF8ak7DaPRrQrhcs=";
 
   preBuild = ''
     echo r${finalAttrs.version} > version.txt
