From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.breathe: 4.35.0-unstable-2025-01-16 -> 5.0.0a5
Date: Tue, 26 Aug 2025 23:59:41 +0000
Message-ID: <437335.patch.5f079edb547e@nixpkgs.nixlore.dev>
In-Reply-To: <437335@nixpkgs.nixlore.dev>
References: <437335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437335/commits/5f079edb547e93f4edc5ae50d3e39ab68f256364
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/breathe/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/breathe/default.nix b/pkgs/development/python-modules/breathe/default.nix
index 8cd7e885a060..8ce4e43d3680 100644
--- a/pkgs/development/python-modules/breathe/default.nix
+++ b/pkgs/development/python-modules/breathe/default.nix
@@ -9,9 +9,9 @@
   sphinx,
 }:
 
-buildPythonPackage {
+buildPythonPackage rec {
   pname = "breathe";
-  version = "4.35.0-unstable-2025-01-16";
+  version = "5.0.0a5";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -19,8 +19,8 @@ buildPythonPackage {
   src = fetchFromGitHub {
     owner = "breathe-doc";
     repo = "breathe";
-    rev = "9711e826e0c46a635715e5814a83cab9dda79b7b"; # 4.35.0 lacks sphinx 7.2+ compat
-    hash = "sha256-Ie+8RLWeBgbC4s3TC6ege2YNdfdM0d906BPxB7EOwq8=";
+    tag = "v${version}";
+    hash = "sha256-tCpnjOm3HPsnAtvamqN0weEN5C2bZWTVOTU6YYXrjkI=";
   };
 
   build-system = [ flit-core ];
