From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xtb: 6.7.1-unstable-2026-05-16 -> bleed-unstable-2026-07-13
Date: Thu, 02 Jul 2026 04:50:07 +0000
Message-ID: <537667.patch.1b6356bd485d@nixpkgs.nixlore.dev>
In-Reply-To: <537667@nixpkgs.nixlore.dev>
References: <537667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537667/commits/1b6356bd485dc98bb1101d8abef6e61c26290b24
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xt/xtb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xt/xtb/package.nix b/pkgs/by-name/xt/xtb/package.nix
index 278220960454..ea5836ea5cb5 100644
--- a/pkgs/by-name/xt/xtb/package.nix
+++ b/pkgs/by-name/xt/xtb/package.nix
@@ -30,15 +30,15 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "xtb";
   # No tagged release supports the tblite 0.6 / dftd4 4.2 API; the latest tag (6.7.1) targets
   # tblite 0.3. Track master, which builds against the current grimme-lab stack packaged in nixpkgs
-  version = "6.7.1-unstable-2026-05-16";
+  version = "6.7.1-unstable-2026-07-13";
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "grimme-lab";
     repo = "xtb";
-    rev = "2b5cd4829290775e575807daee21560f851ff7e1";
-    hash = "sha256-dnpmbjLG6xKSLXEUdwndsA0ADTEyaTY9fJiOSXI7jD4=";
+    rev = "b31754bf3c7cccf8c242c469b03ae675e04bd608";
+    hash = "sha256-HLKSVP/U6rggFYE9l7e4rRBGxkdWCmiYf/KpsQmF3Yw=";
   };
 
   # The `solve`/`solve4` eigensolvers size the DSYGVD workspace from a `LWORK = -1` query.
