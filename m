From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s7: 11.7-unstable-2025-12-31 -> 11.7-unstable-2026-01-07
Date: Fri, 09 Jan 2026 20:08:29 +0000
Message-ID: <478512.patch.0c93dc8b1aaf@nixpkgs.nixlore.dev>
In-Reply-To: <478512@nixpkgs.nixlore.dev>
References: <478512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478512/commits/0c93dc8b1aafbf9e86eb737731611795afd94104
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s7/s7/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/s7/s7/package.nix b/pkgs/by-name/s7/s7/package.nix
index 92c0dae79bbc..e9978421ef22 100644
--- a/pkgs/by-name/s7/s7/package.nix
+++ b/pkgs/by-name/s7/s7/package.nix
@@ -26,14 +26,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "s7";
-  version = "11.7-unstable-2025-12-31";
+  version = "11.7-unstable-2026-01-07";
 
   src = fetchFromGitLab {
     domain = "cm-gitlab.stanford.edu";
     owner = "bil";
     repo = "s7";
-    rev = "6d5a3fcf7c62653c6fa7e611b74338cd38b75794";
-    hash = "sha256-9MnxpUe148O3FbvbE9sBElmZU42mNb6d5vVs7coJNo4=";
+    rev = "5f6a6ab3af054cf74280d3798aff63a6deb22c86";
+    hash = "sha256-QEEq6ac0OxnmH0p/M/uLRMd5uBIE9JnLdkjtsDqlT48=";
   };
 
   buildInputs =
