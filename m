From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shelter: 0-unstable-2026-06-05 -> 0-unstable-2026-06-10
Date: Sun, 12 Jul 2026 06:42:24 +0000
Message-ID: <540969.patch.5134a6bc78f9@nixpkgs.nixlore.dev>
In-Reply-To: <540969@nixpkgs.nixlore.dev>
References: <540969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540969/commits/5134a6bc78f9beec7c4a300adeb381dc7c3e9a52
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shelter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shelter/package.nix b/pkgs/by-name/sh/shelter/package.nix
index b837c77bd8ee..de0af13934b9 100644
--- a/pkgs/by-name/sh/shelter/package.nix
+++ b/pkgs/by-name/sh/shelter/package.nix
@@ -10,12 +10,12 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "shelter";
-  version = "0-unstable-2026-06-05";
+  version = "0-unstable-2026-06-10";
   src = fetchFromGitHub {
     owner = "uwu";
     repo = "shelter";
-    rev = "4c08e2e8ad5d7e8fe741be3c9e2151ec25d20d8d";
-    hash = "sha256-8poWWDuCOrgJYjwRfOPIXTdyVlau5SxG9FxjcN8o/wo=";
+    rev = "6217da059488a0d367b661c20ae5fa52e3cbbe9c";
+    hash = "sha256-aF13I8zLF1mluhnE8OJSwnatCcqujP1UuQDlbXEUhPM=";
   };
 
   nativeBuildInputs = [
