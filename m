From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wasm-tools: 2.1.0 -> 2.2.0
Date: Tue, 24 Nov 2026 10:51:06 +0000
Message-ID: <592517.patch.b7134e21c925@nixpkgs.nixlore.dev>
In-Reply-To: <592517@nixpkgs.nixlore.dev>
References: <592517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592517/commits/b7134e21c925d3dd364afaf021768da5a8384d07
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wasm-tools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wasm-tools/default.nix b/pkgs/development/python-modules/wasm-tools/default.nix
index 75cc5de27700..86e780672ac7 100644
--- a/pkgs/development/python-modules/wasm-tools/default.nix
+++ b/pkgs/development/python-modules/wasm-tools/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "wasm-tools";
-  version = "2.1.0";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "appthreat";
     repo = "wasm-tools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AwpQ5jCg6C7opBLaL6GU3Ve2iiwxkNl6CpL6oS3osfU=";
+    hash = "sha256-IBnVNiRmAJlDzcbIyGl+QL6qEvzlXLelJH+zlw9lD+Y=";
   };
 
   postPatch = ''
