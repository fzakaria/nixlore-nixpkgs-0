From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xtb: 6.7.1-unstable-2026-07-13 -> bleed-unstable-2026-09-25
Date: Fri, 07 Aug 2026 11:50:34 +0000
Message-ID: <550152.patch.0b91558c1fef@nixpkgs.nixlore.dev>
In-Reply-To: <550152@nixpkgs.nixlore.dev>
References: <550152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550152/commits/0b91558c1fef81075f70efa675c23019e2502229
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xt/xtb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xt/xtb/package.nix b/pkgs/by-name/xt/xtb/package.nix
index ea5836ea5cb5..4e08993f7aa6 100644
--- a/pkgs/by-name/xt/xtb/package.nix
+++ b/pkgs/by-name/xt/xtb/package.nix
@@ -30,15 +30,15 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "xtb";
   # No tagged release supports the tblite 0.6 / dftd4 4.2 API; the latest tag (6.7.1) targets
   # tblite 0.3. Track master, which builds against the current grimme-lab stack packaged in nixpkgs
-  version = "6.7.1-unstable-2026-07-13";
+  version = "bleed-unstable-2026-09-25";
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "grimme-lab";
     repo = "xtb";
-    rev = "b31754bf3c7cccf8c242c469b03ae675e04bd608";
-    hash = "sha256-HLKSVP/U6rggFYE9l7e4rRBGxkdWCmiYf/KpsQmF3Yw=";
+    rev = "17790202eb14eeb40effc05008f5508fb0a52157";
+    hash = "sha256-3P+X/zLUM0BVSAKow3Z/7aylZ9IZMDS2R+/NZSJRE4U=";
   };
 
   # The `solve`/`solve4` eigensolvers size the DSYGVD workspace from a `LWORK = -1` query.
