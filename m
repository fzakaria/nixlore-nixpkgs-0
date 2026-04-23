From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tdns-cli: unstable-2021-02-19 -> 0.0.5-unstable-2026-02-23
Date: Thu, 23 Apr 2026 20:00:10 +0000
Message-ID: <512892.patch.70fa0789bcb0@nixpkgs.nixlore.dev>
In-Reply-To: <512892@nixpkgs.nixlore.dev>
References: <512892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512892/commits/70fa0789bcb0990a2b61908bec869a32a46cb48c
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/td/tdns-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/td/tdns-cli/package.nix b/pkgs/by-name/td/tdns-cli/package.nix
index e16e62e323bc..406d02d3d91e 100644
--- a/pkgs/by-name/td/tdns-cli/package.nix
+++ b/pkgs/by-name/td/tdns-cli/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage {
   pname = "tdns-cli";
-  version = "unstable-2021-02-19";
+  version = "0.0.5-unstable-2026-02-23";
 
   src = fetchFromGitHub {
     owner = "rotty";
     repo = "tdns-cli";
-    rev = "9a5455fe8a52f3f14dc55ef81511b479c8cd70ea";
-    hash = "sha256-BGxkqlKg81izq4eOBEZFJ/MPb3UCSOo8ZTYTjtjierk=";
+    rev = "404ba636e031ff6101da633d3a572b1b075c0f37";
+    hash = "sha256-e1JEQQI8226Ey5b3Z02xEAfy22eLPC10ANQVHAM7hDs=";
   };
 
-  cargoHash = "sha256-KDZGTGLHLuZgFtzIp+lL0VIiQcYspvxAivp7hVE9V/A=";
+  cargoHash = "sha256-G6YVZf2TxtIvEEeUtHWDITQfUayhEjS2QtXNSsvwg2M=";
 
   meta = {
     description = "DNS tool that aims to replace dig and nsupdate";
