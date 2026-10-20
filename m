From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-absorb: move pkg-config to nativeBuildInputs
Date: Tue, 20 Oct 2026 12:05:14 +0000
Message-ID: <576373.patch.f807bc959dbf@nixpkgs.nixlore.dev>
In-Reply-To: <576373@nixpkgs.nixlore.dev>
References: <576373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576373/commits/f807bc959dbfe348d428aad46e808c60d3ead0a4
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-absorb/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-absorb/package.nix b/pkgs/by-name/gi/git-absorb/package.nix
index 6aeda4aef0f2..43afc6408275 100644
--- a/pkgs/by-name/gi/git-absorb/package.nix
+++ b/pkgs/by-name/gi/git-absorb/package.nix
@@ -28,6 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     asciidoc
     installShellFiles
+    pkg-config
     which # used by Documentation/Makefile
   ];
 
@@ -40,7 +41,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeCheckInputs = [
     gitMinimal
-    pkg-config
   ];
 
   buildInputs = [
