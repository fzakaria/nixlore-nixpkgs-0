From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.amaranth-soc: 0.1a-unstable-2026-01-28 -> 0.1a-unstable-2026-02-24
Date: Fri, 27 Feb 2026 01:06:27 +0000
Message-ID: <494540.patch.05bc1707d222@nixpkgs.nixlore.dev>
In-Reply-To: <494540@nixpkgs.nixlore.dev>
References: <494540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494540/commits/05bc1707d222cf055793d37147c12876779b7a05
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/amaranth-soc/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/amaranth-soc/default.nix b/pkgs/development/python-modules/amaranth-soc/default.nix
index 0823af52f151..c6c00ed1ee69 100644
--- a/pkgs/development/python-modules/amaranth-soc/default.nix
+++ b/pkgs/development/python-modules/amaranth-soc/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "amaranth-soc";
-  version = "0.1a-unstable-2026-01-28";
+  version = "0.1a-unstable-2026-02-24";
   pyproject = true;
   # from `pdm show`
   realVersion =
@@ -22,8 +22,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "amaranth-lang";
     repo = "amaranth-soc";
-    rev = "12a83ad650ae88fcc1b0821a4bb6f4bbf7e19707";
-    hash = "sha256-qW2Uie4E/PeIHjTCEnnZwBO3mv4UBMH+vlYK+fHFh+Q=";
+    rev = "a585f4c6465c220076bfb029c5d991761a9ae128";
+    hash = "sha256-h/+/qsktufQBYlVdBmWIPH1sqQzxsaPCW9bRZRNqCD0=";
   };
 
   build-system = [ pdm-backend ];
