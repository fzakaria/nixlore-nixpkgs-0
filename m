From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] itd: 1.1.0 -> 1.1.1
Date: Wed, 19 Aug 2026 10:13:59 +0000
Message-ID: <554240.patch.a889ce2a9170@nixpkgs.nixlore.dev>
In-Reply-To: <554240@nixpkgs.nixlore.dev>
References: <554240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554240/commits/a889ce2a9170ac6da52a6b1d1a19bae305e0b986
X-GitHub-Login: MaxwellDupre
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
