From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.argparse-manpage: 4.6 -> 4.7
Date: Tue, 19 Aug 2025 13:01:46 +0000
Message-ID: <434985.patch.305f5ff54729@nixpkgs.nixlore.dev>
In-Reply-To: <434985@nixpkgs.nixlore.dev>
References: <434985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434985/commits/305f5ff5472926d544ccf5c2e51164601eb5e071
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/argparse-manpage/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/argparse-manpage/default.nix b/pkgs/development/python-modules/argparse-manpage/default.nix
index 73281ff48f95..5b4fbdaeff6e 100644
--- a/pkgs/development/python-modules/argparse-manpage/default.nix
+++ b/pkgs/development/python-modules/argparse-manpage/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "argparse-manpage";
-  version = "4.6";
+  version = "4.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "praiskup";
     repo = "argparse-manpage";
     tag = "v${version}";
-    hash = "sha256-2GJDFLCaPTb8sQCAv9qZ+pIysFE7IaKh9co3Mb8Dutc=";
+    hash = "sha256-nonC0oK3T/8+gSa0lRaCf2wvvXoRBPP8b1jioNmW4qI=";
   };
 
   nativeBuildInputs = [
@@ -50,7 +50,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Automatically build man-pages for your Python project";
     homepage = "https://github.com/praiskup/argparse-manpage";
-    changelog = "https://github.com/praiskup/argparse-manpage/blob/${src.rev}/NEWS";
+    changelog = "https://github.com/praiskup/argparse-manpage/blob/${src.tag}/NEWS";
     license = licenses.asl20;
     maintainers = with maintainers; [ nickcao ];
     mainProgram = "argparse-manpage";
