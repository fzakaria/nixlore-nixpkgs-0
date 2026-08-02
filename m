From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cntr: 2.0.0 -> 2.1.0
Date: Sun, 02 Aug 2026 15:31:10 +0000
Message-ID: <548453.patch.adbd290af20e@nixpkgs.nixlore.dev>
In-Reply-To: <548453@nixpkgs.nixlore.dev>
References: <548453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548453/commits/adbd290af20e3829b28479d10fdd25ed83103b78
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cn/cntr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cn/cntr/package.nix b/pkgs/by-name/cn/cntr/package.nix
index 9aecc12ff9eb..24c59d328ac3 100644
--- a/pkgs/by-name/cn/cntr/package.nix
+++ b/pkgs/by-name/cn/cntr/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cntr";
-  version = "2.0.0";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "Mic92";
     repo = "cntr";
     rev = finalAttrs.version;
-    sha256 = "sha256-4HBOUx9086nn3hRBLA4zuH0Dq+qDZHgo3DivmiEMh3w=";
+    sha256 = "sha256-SnOIJ6tDyILaQGpnAKbQCkz/MRFCZPhQKNWpoajI8S0=";
   };
 
-  cargoHash = "sha256-FBlKxQcQRkz5dYInot2WtZfUSAaX+7qlin+cLf3h8f4=";
+  cargoHash = "sha256-cpSonMLATzWsCElvi4G1J9OA/FYa90I7SOelr+r+trk=";
 
   passthru.tests = nixosTests.cntr;
 
