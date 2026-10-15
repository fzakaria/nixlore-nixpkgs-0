From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fontmake: 3.12.1 -> 3.12.2
Date: Thu, 15 Oct 2026 07:48:35 +0000
Message-ID: <574332.patch.274424970e2d@nixpkgs.nixlore.dev>
In-Reply-To: <574332@nixpkgs.nixlore.dev>
References: <574332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574332/commits/274424970e2d50a29ab81ed1f2d0ca5db762b1da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fontmake/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fontmake/default.nix b/pkgs/development/python-modules/fontmake/default.nix
index eb8d3978bc9c..6eb3268c3702 100644
--- a/pkgs/development/python-modules/fontmake/default.nix
+++ b/pkgs/development/python-modules/fontmake/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fontmake";
-  version = "3.12.1";
+  version = "3.12.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googlefonts";
     repo = "fontmake";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dgforezrilmD2d6MFY3Z5X/82yPRfSW/I/OxXcZ+xJw=";
+    hash = "sha256-RtarjbL4uVBsOM303GDA1BTH3UuPIIQdJGwOAGhvPss=";
   };
 
   build-system = [
