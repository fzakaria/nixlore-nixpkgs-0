From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ufo2ft: 3.9.1 -> 3.11.0
Date: Fri, 13 Nov 2026 14:54:34 +0000
Message-ID: <587716.patch.df4d02fdedd1@nixpkgs.nixlore.dev>
In-Reply-To: <587716@nixpkgs.nixlore.dev>
References: <587716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587716/commits/df4d02fdedd13ee8237a2f3db626649b534430f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ufo2ft/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ufo2ft/default.nix b/pkgs/development/python-modules/ufo2ft/default.nix
index 7363fd85fdc1..8987880f1a79 100644
--- a/pkgs/development/python-modules/ufo2ft/default.nix
+++ b/pkgs/development/python-modules/ufo2ft/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ufo2ft";
-  version = "3.9.1";
+  version = "3.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googlefonts";
     repo = "ufo2ft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0IXOWUEoQY+QJHJDR3YR86+OkO3pIdGYUfQSt+SF80I=";
+    hash = "sha256-IWndaY9zvzq1m5ckcgcWIJGN2OhzH9V48sVgD+3sfZQ=";
   };
 
   build-system = [
