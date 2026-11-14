From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] barracuda: 0.5.0 -> 0.6.1
Date: Sat, 14 Nov 2026 05:27:29 +0000
Message-ID: <587971.patch.42d101633db2@nixpkgs.nixlore.dev>
In-Reply-To: <587971@nixpkgs.nixlore.dev>
References: <587971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587971/commits/42d101633db2da7c2914492b00cd62cbccd6a650
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/barracuda/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ba/barracuda/package.nix b/pkgs/by-name/ba/barracuda/package.nix
index aeb3a68b23d7..5e02703d1c8a 100644
--- a/pkgs/by-name/ba/barracuda/package.nix
+++ b/pkgs/by-name/ba/barracuda/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "barracuda";
-  version = "0.5.0";
+  version = "0.6.1";
 
   src = fetchFromGitHub {
     owner = "Zaneham";
     repo = "Booth";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WQGnW7fpTIJuUkf9OYWPPWbE4VMhfff32bKGR9e01oQ=";
+    hash = "sha256-+s8zrFInDfnFU1e69XNXzrXWQLD4vWJJjVvL7btDYN0=";
   };
 
   strictDeps = true;
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    install -Dm755 barracuda -t $out/bin
+    install -Dm755 kath -t $out/bin
 
     runHook postInstall
   '';
@@ -43,6 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ dstremur ];
     license = lib.licenses.asl20;
     platforms = [ "x86_64-linux" ];
-    mainProgram = "barracuda";
+    mainProgram = "kath";
   };
 })
