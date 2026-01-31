From: "MCB-SMART-BOY" <mcb2720838051@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] neve: format build flags
Date: Sat, 31 Jan 2026 13:34:50 +0000
Message-ID: <485624.patch.a95d28b98a67@nixpkgs.nixlore.dev>
In-Reply-To: <485624@nixpkgs.nixlore.dev>
References: <485624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485624/commits/a95d28b98a672e4cb7a0f75b1e705596cd35de41
X-GitHub-Login: MCB-SMART-BOY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neve/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/neve/package.nix b/pkgs/by-name/ne/neve/package.nix
index bf687926d055..474e36a9e6ef 100644
--- a/pkgs/by-name/ne/neve/package.nix
+++ b/pkgs/by-name/ne/neve/package.nix
@@ -18,8 +18,14 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-c5SwgLMHEuXoR11QACUHnMy9paQsNFXLcoVQfXdrLQo=";
 
-  cargoBuildFlags = [ "--package" "neve" ];
-  cargoTestFlags = [ "--package" "neve" ];
+  cargoBuildFlags = [
+    "--package"
+    "neve"
+  ];
+  cargoTestFlags = [
+    "--package"
+    "neve"
+  ];
   doCheck = false;
 
   nativeBuildInputs = [
