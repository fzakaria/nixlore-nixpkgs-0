From: "mirdukkkkk" <karmulav@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] iloader: 2.3.8 -> 2.3.10
Date: Mon, 19 Oct 2026 21:29:02 +0000
Message-ID: <576130.patch.4af88223ccc9@nixpkgs.nixlore.dev>
In-Reply-To: <576130@nixpkgs.nixlore.dev>
References: <576130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576130/commits/4af88223ccc95120e78fdaa9261d6b7cd1afb9ff
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/il/iloader/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/il/iloader/package.nix b/pkgs/by-name/il/iloader/package.nix
index 0ef5945b5ce6..758eafb4816e 100644
--- a/pkgs/by-name/il/iloader/package.nix
+++ b/pkgs/by-name/il/iloader/package.nix
@@ -22,13 +22,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "iloader";
-  version = "2.3.8";
+  version = "2.3.10";
 
   src = fetchFromGitHub {
     owner = "nab138";
     repo = "iloader";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-97CTooLPAhYt9tzPGWyJNyJcUqvomR1eaSpWnKleMh4=";
+    sha256 = "sha256-/EdansvwPZN9a49I/NuVROfnGwRtpa/XBnSUGF8b95g=";
   };
 
   nodeModules = stdenv.mkDerivation {
@@ -71,7 +71,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoRoot = "src-tauri";
   buildAndTestSubdir = "src-tauri";
-  cargoHash = "sha256-EwgiDDYDD8jDXO0cKQeJOFNGKWgXZw7txCQ3uFReXKI=";
+  cargoHash = "sha256-FLhisKy+vu0/ogKn8pPL0NB1vHephQtAMzQ7NWgwoEs=";
 
   doCheck = false;
 
