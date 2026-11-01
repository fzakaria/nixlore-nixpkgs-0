From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atheme: 7.2.12-unstable-2026-08-18 -> 7.2.12-unstable-2026-11-10
Date: Sun, 01 Nov 2026 09:55:38 +0000
Message-ID: <581681.patch.093a0d95199e@nixpkgs.nixlore.dev>
In-Reply-To: <581681@nixpkgs.nixlore.dev>
References: <581681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581681/commits/093a0d95199e5393ffc4a0b5b5d8f8cef37bfeff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atheme/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/at/atheme/package.nix b/pkgs/by-name/at/atheme/package.nix
index 3dfa23fe249b..d8c0a7a11507 100644
--- a/pkgs/by-name/at/atheme/package.nix
+++ b/pkgs/by-name/at/atheme/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "atheme";
-  version = "7.2.12-unstable-2026-08-18";
+  version = "7.2.12-unstable-2026-11-10";
 
   src = fetchFromGitHub {
     owner = "atheme";
     repo = "atheme";
-    rev = "88de242f4755394746444c7bd28da15127d976d2";
-    hash = "sha256-fX86+8I96FiysiCNJNCFK682GM0T5UJHpA7FjqKNbnE=";
+    rev = "bf55352ddf7ecdacc9c3f7058c5ba05f28887676";
+    hash = "sha256-bGEtRkTJb9umb2yPr/8I3CwsOCKlvJD+PTJ/zoTETOo=";
     # for modules and pinned libmowgli
     fetchSubmodules = true;
     # configure checks for git tree
