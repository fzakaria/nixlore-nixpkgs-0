From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trash-cli: 0.26.9.14 -> 0.26.9.29
Date: Wed, 07 Oct 2026 07:12:40 +0000
Message-ID: <571204.patch.9baae036fac3@nixpkgs.nixlore.dev>
In-Reply-To: <571204@nixpkgs.nixlore.dev>
References: <571204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571204/commits/9baae036fac3ba261d04a52f2cc9a4754e1b639f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trash-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/trash-cli/package.nix b/pkgs/by-name/tr/trash-cli/package.nix
index ffc5c2b68897..44d49229a310 100644
--- a/pkgs/by-name/tr/trash-cli/package.nix
+++ b/pkgs/by-name/tr/trash-cli/package.nix
@@ -9,14 +9,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "trash-cli";
-  version = "0.26.9.14";
+  version = "0.26.9.29";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "andreafrancia";
     repo = "trash-cli";
     rev = finalAttrs.version;
-    hash = "sha256-gmLJDTlCGFOmrUgjrQbdr5WBsS+H0czSKnxcmS8F8MI=";
+    hash = "sha256-3ogZ4BifUMIAG+94LQ3V1LcM0Cm3OT0jvvmf0xrcJfU=";
   };
 
   nativeBuildInputs = [
