From: "Nikhil Singh" <nik.singh710@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omnix: 1.0.3 -> 1.3.0
Date: Wed, 16 Jul 2025 06:36:25 +0000
Message-ID: <425698.patch.e3e9b7992122@nixpkgs.nixlore.dev>
In-Reply-To: <425698@nixpkgs.nixlore.dev>
References: <425698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425698/commits/e3e9b7992122ef69da32dfed5b78bf9967fe9809
X-GitHub-Login: semi710
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omnix/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/om/omnix/package.nix b/pkgs/by-name/om/omnix/package.nix
index cc7fa4da2666..ce51ad8a2afd 100644
--- a/pkgs/by-name/om/omnix/package.nix
+++ b/pkgs/by-name/om/omnix/package.nix
@@ -11,17 +11,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "omnix";
-  version = "1.0.3";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "juspay";
     repo = "omnix";
-    tag = finalAttrs.version;
-    hash = "sha256-vpjYVfs3gS+gkMSgeR3BH4hTLmi/fkWHmCKvSjFq7cg=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wxBZLeYoYIQlZLsWpJty95fUmEbgHPCwbn392b9n3NY=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-Yv5X/lZdQ2vdxLzSPeLx5TNapKtCIQNc6Wy0I+4q4CI=";
+  cargoHash = "sha256-qZv/4P9f87Glif2VsdrY23JGw6bSSQYdekF6erY5owk=";
 
   nativeBuildInputs = [
     installShellFiles
