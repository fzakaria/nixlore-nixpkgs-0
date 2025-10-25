From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.safety: 3.6.2 -> 3.7.0b5
Date: Sat, 25 Oct 2025 19:24:37 +0000
Message-ID: <455615.patch.d9f37d5e2952@nixpkgs.nixlore.dev>
In-Reply-To: <455615@nixpkgs.nixlore.dev>
References: <455615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455615/commits/d9f37d5e29525d743c83f186490ae58fc845652a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/safety/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/safety/default.nix b/pkgs/development/python-modules/safety/default.nix
index 6a4d9e61249c..e3e606997d00 100644
--- a/pkgs/development/python-modules/safety/default.nix
+++ b/pkgs/development/python-modules/safety/default.nix
@@ -31,14 +31,14 @@
 
 buildPythonPackage rec {
   pname = "safety";
-  version = "3.6.2";
+  version = "3.7.0b5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyupio";
     repo = "safety";
     tag = version;
-    hash = "sha256-oGz2ZHGYaHi4RusNbZ5iqxuz2JBbchP5ip+uHHV10U0=";
+    hash = "sha256-5NnbhlxjsTk2sIcOsTs3WqUPA4vjDaruAnO+4Oy3e60=";
   };
 
   patches = [
