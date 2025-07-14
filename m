From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s7: 11.5-unstable-2025-07-04 -> 11.5-unstable-2025-07-14
Date: Mon, 14 Jul 2025 15:37:46 +0000
Message-ID: <425128.patch.f947015bfa7b@nixpkgs.nixlore.dev>
In-Reply-To: <425128@nixpkgs.nixlore.dev>
References: <425128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425128/commits/f947015bfa7b6744caaa9ba57fbc9125d5a6c206
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s7/s7/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/s7/s7/package.nix b/pkgs/by-name/s7/s7/package.nix
index 5e658baf0f60..4d6ee771f7b8 100644
--- a/pkgs/by-name/s7/s7/package.nix
+++ b/pkgs/by-name/s7/s7/package.nix
@@ -19,14 +19,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "s7";
-  version = "11.5-unstable-2025-07-04";
+  version = "11.5-unstable-2025-07-14";
 
   src = fetchFromGitLab {
     domain = "cm-gitlab.stanford.edu";
     owner = "bil";
     repo = "s7";
-    rev = "3bf6fbd10602b1148addb1d5c59560a3599472a1";
-    hash = "sha256-cI7DIZNFL1QmTYlP+yQp/BbgIvn8ej59PxzvfhTnpwM=";
+    rev = "df56e55d023d0ed9c5be5a4fb6cd7a7f4cbc22fe";
+    hash = "sha256-iFOT7tTCTxOmLKj11NFTJ87ybE7XvLpRVQZgBTEjMbQ=";
   };
 
   buildInputs = [
