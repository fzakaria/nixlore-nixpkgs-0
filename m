From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.volvocarsapi: 0.4.2 -> 0.4.3
Date: Thu, 09 Oct 2025 22:39:22 +0000
Message-ID: <450475.patch.fc2fc674e2c8@nixpkgs.nixlore.dev>
In-Reply-To: <450475@nixpkgs.nixlore.dev>
References: <450475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450475/commits/fc2fc674e2c8c6f33f80bcbcc718d5c25ba58380
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/volvocarsapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/volvocarsapi/default.nix b/pkgs/development/python-modules/volvocarsapi/default.nix
index f63f3a7fcd79..06eddaead2cd 100644
--- a/pkgs/development/python-modules/volvocarsapi/default.nix
+++ b/pkgs/development/python-modules/volvocarsapi/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "volvocarsapi";
-  version = "0.4.2";
+  version = "0.4.3";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "thomasddn";
     repo = "volvo-cars-api";
     tag = "v${version}";
-    hash = "sha256-mVr9bhWK4VWFnR6yfNVFYGMKRSv4XrYP2Wb3nlnDZ+E=";
+    hash = "sha256-GC2vktTFWh4z/sO+2hhsVKInSl5GQCtzq4q0YtfkfKg=";
   };
 
   build-system = [
