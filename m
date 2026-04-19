From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s7: 11.8-unstable-2026-04-08 -> 11.8-unstable-2026-04-17
Date: Sun, 19 Apr 2026 01:42:48 +0000
Message-ID: <511285.patch.017cc27f4bcb@nixpkgs.nixlore.dev>
In-Reply-To: <511285@nixpkgs.nixlore.dev>
References: <511285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511285/commits/017cc27f4bcb88a6aeb26d02c83e93557e86c13d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s7/s7/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/s7/s7/package.nix b/pkgs/by-name/s7/s7/package.nix
index 49b82b18eb30..151cadf6d03c 100644
--- a/pkgs/by-name/s7/s7/package.nix
+++ b/pkgs/by-name/s7/s7/package.nix
@@ -26,14 +26,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "s7";
-  version = "11.8-unstable-2026-04-08";
+  version = "11.8-unstable-2026-04-17";
 
   src = fetchFromGitLab {
     domain = "cm-gitlab.stanford.edu";
     owner = "bil";
     repo = "s7";
-    rev = "efc7d6d94f538fa38c0dc51b967fb561bca63bbb";
-    hash = "sha256-MUP68vOhX+u4Smihe5bMIM5Kf6QCa1TMvKavaUIpX3o=";
+    rev = "57121b5633e0b276c8f13f5abb3cde0db1229d69";
+    hash = "sha256-dbc2H5HML4q3UI9QixykvXlg7SGudMC4Grf9ASsCcG0=";
   };
 
   buildInputs =
