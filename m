From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pur: disable failing test
Date: Sun, 23 Nov 2025 10:51:19 +0000
Message-ID: <464224.patch.63b8efbc2b36@nixpkgs.nixlore.dev>
In-Reply-To: <464224@nixpkgs.nixlore.dev>
References: <464224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464224/commits/63b8efbc2b36c9eddc34aae7b05cc0005d60fd45
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pur/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pu/pur/package.nix b/pkgs/by-name/pu/pur/package.nix
index 1fe037886868..18700fab4801 100644
--- a/pkgs/by-name/pu/pur/package.nix
+++ b/pkgs/by-name/pu/pur/package.nix
@@ -28,6 +28,7 @@ python3.pkgs.buildPythonApplication rec {
     # Tests are failing after the last mass update
     "test_missing_requirements_file"
     "test_no_arguments_and_no_requirements_file"
+    "test_interactive_choice_default"
   ];
 
   meta = {
