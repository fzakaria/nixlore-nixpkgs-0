From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.array-record: 0.8.1 -> 0.8.3
Date: Sun, 07 Dec 2025 20:37:08 +0000
Message-ID: <468775.patch.5cedcb0781ff@nixpkgs.nixlore.dev>
In-Reply-To: <468775@nixpkgs.nixlore.dev>
References: <468775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468775/commits/5cedcb0781ff9a69c661a0a8f6baeda86d0cd864
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google/array_record/compare/v0.8.1...v0.8.3

Changelog: https://github.com/google/array_record/releases/tag/v0.8.3
---
 .../python-modules/array-record/default.nix           | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/array-record/default.nix b/pkgs/development/python-modules/array-record/default.nix
index bf52312777c5..f4d804ab8731 100644
--- a/pkgs/development/python-modules/array-record/default.nix
+++ b/pkgs/development/python-modules/array-record/default.nix
@@ -11,10 +11,10 @@
 
 buildPythonPackage rec {
   pname = "array-record";
-  version = "0.8.1";
+  version = "0.8.3";
   format = "wheel";
 
-  disabled = pythonOlder "3.10" || pythonAtLeast "3.14";
+  disabled = pythonOlder "3.11" || pythonAtLeast "3.15";
 
   src =
     let
@@ -29,9 +29,10 @@ buildPythonPackage rec {
       platform = "manylinux2014_x86_64.manylinux_2_17_x86_64";
       hash =
         {
-          cp311 = "sha256-CQ2ChYqTHjdU4QYvXGLCCudk8+XyTnnqkFQ5OAQ4Oo0=";
-          cp312 = "sha256-AF+29PToM7LeHE5RxiCtajCok7RtwWgDnZuzG3FGYHA=";
-          cp313 = "sha256-N7uALh/cmO22CoWVUsfn1JThQc85C/tzUKz9Y0Z9rq4=";
+          cp311 = "sha256-9ABPzOt5YaLMAJACjmij7rkdP1s4wA1gtTP3AE0dP3s=";
+          cp312 = "sha256-RY9mWN6GyTabI//mTcsxOTqRm5GuLxUUfuK+sgELEio=";
+          cp313 = "sha256-E98a7Js4r+mJc79f489SP4PKkEsEI9hTGZMIdxRbjyg=";
+          cp314 = "sha256-idLPX0cJvjxsKzDA02YAUiM3VjP/zmbcsT2SegvcUig=";
         }
         .${pyShortVersion} or (throw "${pname} is missing hash for ${pyShortVersion}");
     };
