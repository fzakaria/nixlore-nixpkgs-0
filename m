From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yggdrasil-ng: 0.3.1 -> 0.3.2
Date: Sun, 01 Nov 2026 03:39:25 +0000
Message-ID: <581638.patch.287c4a3fa8d9@nixpkgs.nixlore.dev>
In-Reply-To: <581638@nixpkgs.nixlore.dev>
References: <581638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581638/commits/287c4a3fa8d99e42540a955f73f0914396751dbd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yg/yggdrasil-ng/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/yg/yggdrasil-ng/package.nix b/pkgs/by-name/yg/yggdrasil-ng/package.nix
index d8393af543f1..2d04e4491453 100644
--- a/pkgs/by-name/yg/yggdrasil-ng/package.nix
+++ b/pkgs/by-name/yg/yggdrasil-ng/package.nix
@@ -5,16 +5,16 @@
 }:
 rustPlatform.buildRustPackage (oldAttrs: {
   pname = "yggdrasil-ng";
-  version = "0.3.1";
+  version = "0.3.2";
 
   src = fetchFromGitHub {
     owner = "Revertron";
     repo = "Yggdrasil-ng";
     tag = "v${oldAttrs.version}";
-    hash = "sha256-sbohqm2TXFnh03JVCzgy53lsTs1Pg/Elov3qr4mMmAI=";
+    hash = "sha256-UAux898QNT+2EyU4oLJZjmPZmHvv81SyHhx24uV+UeA=";
   };
 
-  cargoHash = "sha256-QdvbVSTGhV+9PF6txwiMCTNx8U20X/Fj9U1YYBvIcX8=";
+  cargoHash = "sha256-wcfMhqQXkHxqPXoZC6jWdtjpEcF/LHG9eOvckJFB6Ok=";
 
   __structuredAttrs = true;
 
