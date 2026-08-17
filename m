From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shelter: 0-unstable-2026-06-10 -> 0-unstable-2026-08-14
Date: Mon, 17 Aug 2026 02:58:44 +0000
Message-ID: <553508.patch.28f876924518@nixpkgs.nixlore.dev>
In-Reply-To: <553508@nixpkgs.nixlore.dev>
References: <553508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553508/commits/28f876924518cc4e42aa979e84a8c71cb74c58c9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shelter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shelter/package.nix b/pkgs/by-name/sh/shelter/package.nix
index de0af13934b9..0d118d895c8b 100644
--- a/pkgs/by-name/sh/shelter/package.nix
+++ b/pkgs/by-name/sh/shelter/package.nix
@@ -10,12 +10,12 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "shelter";
-  version = "0-unstable-2026-06-10";
+  version = "0-unstable-2026-08-14";
   src = fetchFromGitHub {
     owner = "uwu";
     repo = "shelter";
-    rev = "6217da059488a0d367b661c20ae5fa52e3cbbe9c";
-    hash = "sha256-aF13I8zLF1mluhnE8OJSwnatCcqujP1UuQDlbXEUhPM=";
+    rev = "d7cc2ce46e94c0dbbd28af741cb2f0c09d1b77fc";
+    hash = "sha256-HFfggRZHVtkxvphllcYsbKa+CaifvUfb8tkhv7awrF4=";
   };
 
   nativeBuildInputs = [
