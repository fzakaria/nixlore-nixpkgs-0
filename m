From: "variadico" <variadico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] noti: update project home
Date: Fri, 03 Apr 2026 21:44:54 +0000
Message-ID: <506415.patch.3fea8d0a0309@nixpkgs.nixlore.dev>
In-Reply-To: <506415@nixpkgs.nixlore.dev>
References: <506415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506415/commits/3fea8d0a0309b887f1f432a1cc7911e1140bd779
X-GitHub-Login: variadico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noti/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/no/noti/package.nix b/pkgs/by-name/no/noti/package.nix
index 4cfd4316b9ea..264e5e34fbfe 100644
--- a/pkgs/by-name/no/noti/package.nix
+++ b/pkgs/by-name/no/noti/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildGoModule,
-  fetchFromGitHub,
+  fetchFromCodeberg,
   installShellFiles,
 }:
 
@@ -9,8 +9,8 @@ buildGoModule (finalAttrs: {
   pname = "noti";
   version = "3.8.0";
 
-  src = fetchFromGitHub {
-    owner = "variadico";
+  src = fetchFromCodeberg {
+    owner = "roble";
     repo = "noti";
     tag = finalAttrs.version;
     hash = "sha256-FwOS4ifMiODIzKVQufLhkDYOcmXz9dAfWw+hM3rXT/Y=";
@@ -44,7 +44,7 @@ buildGoModule (finalAttrs: {
       Never sit and wait for some long-running process to finish. Noti can alert
       you when it's done. You can receive messages on your computer or phone.
     '';
-    homepage = "https://github.com/variadico/noti";
+    homepage = "https://codeberg.org/roble/noti";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.stites ];
     mainProgram = "noti";
