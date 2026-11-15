From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] galene: 1.2.1 -> 1.2.2
Date: Sun, 15 Nov 2026 23:53:35 +0000
Message-ID: <588805.patch.72a82366e626@nixpkgs.nixlore.dev>
In-Reply-To: <588805@nixpkgs.nixlore.dev>
References: <588805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588805/commits/72a82366e62674f8043c68719c554e904c18b0f0
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/ga/galene/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ga/galene/package.nix b/pkgs/by-name/ga/galene/package.nix
index 4a8ef2d5d829..6883a9682cd2 100644
--- a/pkgs/by-name/ga/galene/package.nix
+++ b/pkgs/by-name/ga/galene/package.nix
@@ -8,20 +8,19 @@
 
 buildGoModule (finalAttrs: {
   pname = "galene";
-  version = "1.2.1";
+  version = "1.2.2";
 
   src = fetchFromGitHub {
     owner = "jech";
     repo = "galene";
     tag = "galene-${finalAttrs.version}";
-    hash = "sha256-1427Jnr8GJAVaVJiUdhWzsuG68eCp6QCUYvzXq5EwT0=";
+    hash = "sha256-VX/k0Ho092VjL+GIPVDgdlHxLWtTE24QHPMGCLjF6Ew=";
   };
 
-  vendorHash = "sha256-gDn46qIYjAnPn8KmKpIIQrf6vZVtCHhAQ/+OvvWe37Q=";
+  vendorHash = "sha256-v10z9i6sDTXmH6Dp+4O3uAl00dkr9Ig0EaQ2ydQX9as=";
 
   ldflags = [
     "-s"
-    "-w"
   ];
   preCheck = "export TZ=UTC";
 
@@ -49,6 +48,7 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
     teams = [ lib.teams.ngi ];
+    mainProgram = "galene";
     maintainers = with lib.maintainers; [
       rgrunbla
       erdnaxe
