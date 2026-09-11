From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fatou: 0.18.0 -> 0.19.0
Date: Fri, 11 Sep 2026 13:30:18 +0000
Message-ID: <562291.patch.dfcafcf66b71@nixpkgs.nixlore.dev>
In-Reply-To: <562291@nixpkgs.nixlore.dev>
References: <562291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562291/commits/dfcafcf66b71d918be1f4324eeb2c912f3d3237f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fatou/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/fatou/package.nix b/pkgs/by-name/fa/fatou/package.nix
index 6d434baf204c..220767a08eed 100644
--- a/pkgs/by-name/fa/fatou/package.nix
+++ b/pkgs/by-name/fa/fatou/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fatou";
-  version = "0.18.0";
+  version = "0.19.0";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "jolars";
     repo = "fatou";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sM6JfEVCgVbEVuwM/DjxDdrdptZByEEKksTPzGJWIrg=";
+    hash = "sha256-yuSvygSz04GL/YZ0Oa9ljF3bd/gkRg5TlQ+bk28rZqY=";
   };
 
-  cargoHash = "sha256-SHp+mXPXjcA0FiyhN+V/DDvrEG1VI8swOmj7ySQJrEk=";
+  cargoHash = "sha256-5TAUugGNiBsqgb0HOGm4VKCyZDzBy/gKtPFm6kqx9n4=";
 
   nativeBuildInputs = [
     installShellFiles
