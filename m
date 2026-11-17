From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-js-debug: 1.140.0 -> 1.140.1
Date: Tue, 17 Nov 2026 06:21:16 +0000
Message-ID: <589348.patch.d278d2a12912@nixpkgs.nixlore.dev>
In-Reply-To: <589348@nixpkgs.nixlore.dev>
References: <589348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589348/commits/d278d2a1291210bbdb60a83651efdbaa217c7cdc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vs/vscode-js-debug/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vs/vscode-js-debug/package.nix b/pkgs/by-name/vs/vscode-js-debug/package.nix
index 74bcdd18e4a2..4778e38085da 100644
--- a/pkgs/by-name/vs/vscode-js-debug/package.nix
+++ b/pkgs/by-name/vs/vscode-js-debug/package.nix
@@ -15,16 +15,16 @@
 }:
 buildNpmPackage rec {
   pname = "vscode-js-debug";
-  version = "1.140.0";
+  version = "1.140.1";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "vscode-js-debug";
     rev = "v${version}";
-    hash = "sha256-4bYss4fWLGrOsmfKYbaF9zSGl45jmUH73GCuba2IFw0=";
+    hash = "sha256-gvzu9boRxFfBLhUeKqhxWd4P813xwIyN6GQQO/NwONY=";
   };
 
-  npmDepsHash = "sha256-VoWBedocCL1EyMm7y2f4eOfl3s8SB6LujJQp6wAUJRM=";
+  npmDepsHash = "sha256-ogEtUqnKDCJeW9zHOPPA+yxUattshaqa7/gvmhpwJ6Y=";
 
   nativeBuildInputs = [
     pkg-config
