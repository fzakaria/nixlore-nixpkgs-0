From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_minizinc:_2.9.3_=E2=86=92_2.9.7?=
Date: Thu, 04 Jun 2026 04:36:03 +0000
Message-ID: <527840.patch.43ca50fc10ac@nixpkgs.nixlore.dev>
In-Reply-To: <527840@nixpkgs.nixlore.dev>
References: <527840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527840/commits/43ca50fc10ac481cbeaa59e1eda9afe71569eac1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f80d165041d1fa34f4e87f9844c5028348e61f7d)
---
 pkgs/by-name/mi/minizinc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/minizinc/package.nix b/pkgs/by-name/mi/minizinc/package.nix
index 3b64b09d4dbb..4747ebe471fa 100644
--- a/pkgs/by-name/mi/minizinc/package.nix
+++ b/pkgs/by-name/mi/minizinc/package.nix
@@ -31,13 +31,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "minizinc";
-  version = "2.9.3";
+  version = "2.9.7";
 
   src = fetchFromGitHub {
     owner = "MiniZinc";
     repo = "libminizinc";
-    rev = finalAttrs.version;
-    sha256 = "sha256-eu2yNRESypXWCn8INTjGwwRXTWdGYvah/hc2iqFKQmw=";
+    tag = finalAttrs.version;
+    hash = "sha256-k9imUrGn6VyQVvHU8Ef9wvBIOEHA3SSmEwIui3fW9JI=";
   };
 
   nativeBuildInputs = [
