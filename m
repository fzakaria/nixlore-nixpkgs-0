From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.htmltools: 0.6.1 -> 0.7.0
Date: Mon, 25 May 2026 10:04:10 +0000
Message-ID: <523939.patch.dad9d99cb28f@nixpkgs.nixlore.dev>
In-Reply-To: <523939@nixpkgs.nixlore.dev>
References: <523939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523939/commits/dad9d99cb28f4dd67657dbfb786a4be4f206f92a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/htmltools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/htmltools/default.nix b/pkgs/development/python-modules/htmltools/default.nix
index dd8d04dbf724..4c2372809e6d 100644
--- a/pkgs/development/python-modules/htmltools/default.nix
+++ b/pkgs/development/python-modules/htmltools/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "htmltools";
-  version = "0.6.1";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "posit-dev";
     repo = "py-htmltools";
     tag = "v${version}";
-    hash = "sha256-psrTSy4NhhsZamB7lQDt+n6LUDiRcHD5+FFqTIIrnZc=";
+    hash = "sha256-Cs/aft5mghyRnMCeLrCMXRs3c5SmAZ/xPG0s7NBf8Yc=";
   };
 
   build-system = [
