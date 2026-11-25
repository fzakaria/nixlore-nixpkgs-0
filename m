From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] temporal-cli: 1.10.0 -> 1.10.1
Date: Wed, 25 Nov 2026 19:18:23 +0000
Message-ID: <593238.patch.37509312b71a@nixpkgs.nixlore.dev>
In-Reply-To: <593238@nixpkgs.nixlore.dev>
References: <593238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593238/commits/37509312b71aeee5e5b983203990d02e006f6df0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/temporal-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/temporal-cli/package.nix b/pkgs/by-name/te/temporal-cli/package.nix
index aecb95aee404..474f32891271 100644
--- a/pkgs/by-name/te/temporal-cli/package.nix
+++ b/pkgs/by-name/te/temporal-cli/package.nix
@@ -11,16 +11,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "temporal-cli";
-  version = "1.10.0";
+  version = "1.10.1";
 
   src = fetchFromGitHub {
     owner = "temporalio";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-o9sz85CZpAuKbXqp0IUG1t11eT9DSEWPKmPg7Rg4kAY=";
+    hash = "sha256-Ob1F4H9m6uM4+j5TNKJ4a8rkiChtscCGePGuJYXnJ8s=";
   };
 
-  vendorHash = "sha256-yuPnRMuPSAzIQCaiStlz5aZRpymZCLowgcGbglhQ4JM=";
+  vendorHash = "sha256-ceAy/fQ2v03SOwOtYEiey60NelpYXcBRxesPaMRzzUM=";
 
   __structuredAttrs = true;
 
