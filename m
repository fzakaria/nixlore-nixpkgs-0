From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flying-carpet: 10.0.5 -> 10.0.6
Date: Mon, 02 Nov 2026 07:55:35 +0000
Message-ID: <582128.patch.09388413ab36@nixpkgs.nixlore.dev>
In-Reply-To: <582128@nixpkgs.nixlore.dev>
References: <582128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582128/commits/09388413ab367c4439c59538c5a185df093efbd5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flying-carpet/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flying-carpet/package.nix b/pkgs/by-name/fl/flying-carpet/package.nix
index d4d6e950a036..7dcd308d5631 100644
--- a/pkgs/by-name/fl/flying-carpet/package.nix
+++ b/pkgs/by-name/fl/flying-carpet/package.nix
@@ -19,16 +19,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "flying-carpet";
-  version = "10.0.5";
+  version = "10.0.6";
 
   src = fetchFromGitHub {
     owner = "spieglt";
     repo = "FlyingCarpet";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-A+OxZ2e2JNV1iH6m6pDtPFL4ESnwajvGp4ReDlK3S04=";
+    hash = "sha256-OqSqCNGVNtYNUry7QjR5JryQAu0xVqMv/cYgKy477N0=";
   };
 
-  cargoHash = "sha256-F+fJb1S221qRNcxXJD6ZLGfeq8cMkIRf/SiaO3V/YGM=";
+  cargoHash = "sha256-eZj/5iB6aCrn40Ogt2vMuXB8C6zI85p3K8AEiSSnIJA=";
 
   nativeBuildInputs = [
     cargo-tauri.hook
