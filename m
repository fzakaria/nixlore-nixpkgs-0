From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.whenever: 0.11.0 -> 1.0.0b0
Date: Tue, 17 Nov 2026 05:59:06 +0000
Message-ID: <589346.patch.e2f5c2f6cf28@nixpkgs.nixlore.dev>
In-Reply-To: <589346@nixpkgs.nixlore.dev>
References: <589346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589346/commits/e2f5c2f6cf289724b82ddc76da1d77665e809411
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/whenever/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/whenever/default.nix b/pkgs/development/python-modules/whenever/default.nix
index 36be3ece0770..62c4c47e3ed3 100644
--- a/pkgs/development/python-modules/whenever/default.nix
+++ b/pkgs/development/python-modules/whenever/default.nix
@@ -20,19 +20,19 @@
 
 buildPythonPackage rec {
   pname = "whenever";
-  version = "0.11.0";
+  version = "1.0.0b0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ariebovenberg";
     repo = "whenever";
     tag = version;
-    hash = "sha256-oSrHu2DicPWg1x1hpq1vHhVQ/3Fsc17zNMuwsGAYo/E=";
+    hash = "sha256-Ipu38SspuCJvkkixsD8I3OtAta4uMoR3ml1AcNIpAcA=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit src;
-    hash = "sha256-ZJhHIY9oFGGfK0XdZtzH7uSqbg3y3aDEh5q4ba5W0tI=";
+    hash = "sha256-rPsrONBEhbvKNGmriM+pZ3ZHVofqtHmNrqtCSnWekLM=";
   };
 
   build-system = [
