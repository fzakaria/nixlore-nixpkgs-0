From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.planetary-computer: 1.0.0.post0 -> 1.0.0
Date: Sun, 31 Aug 2025 03:42:44 +0000
Message-ID: <438794.patch.7391a28cef2a@nixpkgs.nixlore.dev>
In-Reply-To: <438794@nixpkgs.nixlore.dev>
References: <438794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438794/commits/7391a28cef2adb27db6b49f0ba10cc7766bc937a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/planetary-computer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/planetary-computer/default.nix b/pkgs/development/python-modules/planetary-computer/default.nix
index 7014512b6e4c..ce73986d233d 100644
--- a/pkgs/development/python-modules/planetary-computer/default.nix
+++ b/pkgs/development/python-modules/planetary-computer/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage rec {
   pname = "planetary-computer";
-  version = "1.0.0.post0";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "planetary-computer-sdk-for-python";
     tag = "v${version}";
-    hash = "sha256-NPHUxThSZzENw4W91WAOqChyIl6Z/Afi4mddz+lXlXA=";
+    hash = "sha256-FcTEXtZ2zZQ3i4zmwecaZHdaHni7UbHSF9TDKP/k4sw=";
   };
 
   build-system = [
