From: "maxicode2" <65052855+maxicode2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] applesauce: 0.5.20 -> 0.5.21
Date: Sat, 15 Nov 2025 03:20:05 +0000
Message-ID: <461802.patch.8ee56b5d27ee@nixpkgs.nixlore.dev>
In-Reply-To: <461802@nixpkgs.nixlore.dev>
References: <461802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461802/commits/8ee56b5d27eeceaba145c875a77d81828cde1339
X-GitHub-Login: maxicode2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/applesauce/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/applesauce/package.nix b/pkgs/by-name/ap/applesauce/package.nix
index ea721fe91a14..00d0c49e8752 100644
--- a/pkgs/by-name/ap/applesauce/package.nix
+++ b/pkgs/by-name/ap/applesauce/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "applesauce";
-  version = "0.5.20";
+  version = "0.5.21";
 
   src = fetchFromGitHub {
     owner = "Dr-Emann";
     repo = "applesauce";
     tag = "applesauce-cli-v${finalAttrs.version}";
-    hash = "sha256-KiivMFp772x/rFHh9PpDBjCxxC/6n6+KyAaZTmhnZV0=";
+    hash = "sha256-Dd1gfjtg1kEXyDakIoAkbu+iiRafykPO39z7tMJylkM=";
   };
 
-  cargoHash = "sha256-WyDHp34NQi3/OotM4+4/d4ySOSYg+PDDmnLUn5R9yaU=";
+  cargoHash = "sha256-fx/D5Bt5YKySJXZRBHlJlAiFWu5++JXgHK1jSKvWEiA=";
 
   meta = {
     description = "Transparent compression for Apple File System Compression (AFSC)";
