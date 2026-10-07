From: "dialga-cmd" <adityaraj1234@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lucidgrasp: 1.2.3 -> 1.3.0
Date: Wed, 07 Oct 2026 08:41:12 +0000
Message-ID: <571218.patch.0f2f0db71b15@nixpkgs.nixlore.dev>
In-Reply-To: <571218@nixpkgs.nixlore.dev>
References: <571218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571218/commits/0f2f0db71b15f65aaa42cc3de3b08a4b17ce36fd
X-GitHub-Login: dialga-cmd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lucidgrasp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/lucidgrasp/package.nix b/pkgs/by-name/lu/lucidgrasp/package.nix
index bed9937707b0..e354d82834d7 100644
--- a/pkgs/by-name/lu/lucidgrasp/package.nix
+++ b/pkgs/by-name/lu/lucidgrasp/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lucidgrasp";
-  version = "1.2.3";
+  version = "1.3.0";
   strictDeps = true;
   __structuredAttrs = true;
 
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "dialga-cmd";
     repo = "LucidGrasp";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-/Jpm9NpikIANEPTiadJQqgowj8ZW0qWp+NVl4csDDG4=";
+    hash = "sha256-UPI7YHI3mGoMwfG8QGMLtrNTddtqnAN8BNo8EAWCSy4=";
   };
 
   nativeBuildInputs = [
