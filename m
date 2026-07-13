From: =?utf-8?q?Mart=C3=ADn_Cigorraga?= <cig0.github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openshell: 0.0.30 -> 0.0.80
Date: Mon, 13 Jul 2026 02:24:10 +0000
Message-ID: <541288.patch.2a724b6f7f2a@nixpkgs.nixlore.dev>
In-Reply-To: <541288@nixpkgs.nixlore.dev>
References: <541288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541288/commits/2a724b6f7f2add4651c940986757f36bf1034195
X-GitHub-Login: cig0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openshell/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/openshell/package.nix b/pkgs/by-name/op/openshell/package.nix
index bc0c1885360f..a98b55245927 100644
--- a/pkgs/by-name/op/openshell/package.nix
+++ b/pkgs/by-name/op/openshell/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "openshell";
-  version = "0.0.36";
+  version = "0.0.80";
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "OpenShell";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AnZliQrn5kwaVJw1LEorT+VPtIk2NIbVY0QISxfnORs=";
+    hash = "sha256-kl2ngpl0ASOu+2wTJglQNTYgzxQcoVttP6KXbcYa/WY=";
   };
 
-  cargoHash = "sha256-kmmzzph39KaAXkEbjOHMoTRltX2ttqxtHppb6apoSSs=";
+  cargoHash = "sha256-5Zb9HqEndTn1iKJQSS4mdfDfGdXnHzof7nnaQgS0sTU=";
 
   nativeBuildInputs = [
     pkg-config
@@ -66,7 +66,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       see and do, and where inference goes. It enables claws to run in isolated
       sandboxes, with fine-grained control over privacy and security.
     '';
-    maintainers = with lib.maintainers; [ wishstudio ];
+    maintainers = with lib.maintainers; [
+      cig0
+      wishstudio
+    ];
     mainProgram = "openshell";
     platforms = lib.platforms.all;
   };
