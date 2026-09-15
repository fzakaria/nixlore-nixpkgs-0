From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ranger: 1.9.4-unstable-2026-08-31 -> 1.9.4-unstable-2026-09-09
Date: Tue, 15 Sep 2026 07:34:05 +0000
Message-ID: <563498.patch.64bf75038bef@nixpkgs.nixlore.dev>
In-Reply-To: <563498@nixpkgs.nixlore.dev>
References: <563498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563498/commits/64bf75038bef393bb989c8cd7efd6e68166e4740
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ranger/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/ranger/package.nix b/pkgs/by-name/ra/ranger/package.nix
index e99ba89ac4ff..36411d065d3a 100644
--- a/pkgs/by-name/ra/ranger/package.nix
+++ b/pkgs/by-name/ra/ranger/package.nix
@@ -19,14 +19,14 @@
 
 python3Packages.buildPythonApplication {
   pname = "ranger";
-  version = "1.9.4-unstable-2026-08-31";
+  version = "1.9.4-unstable-2026-09-09";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ranger";
     repo = "ranger";
-    rev = "378640829b10696b901ee2835ac3fa1acd980aed";
-    hash = "sha256-xNH3z/7lXIcLtk9PimA5GZZz22sGETp8S8YyGMF0AuQ=";
+    rev = "46e957af9762dd2fcaabfbef4d3c45c16edd1184";
+    hash = "sha256-y5b0NqOGGjNNbk40PJ62tMymCP03MB3UbJ5299MTQCw=";
   };
 
   build-system = with python3Packages; [
