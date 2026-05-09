From: "Kauan Decarli" <kauandecarli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] thcrap-steam-proton-wrapper: update repo owner
Date: Sat, 09 May 2026 19:02:45 +0000
Message-ID: <518476.patch.2ff989da5fcb@nixpkgs.nixlore.dev>
In-Reply-To: <518476@nixpkgs.nixlore.dev>
References: <518476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518476/commits/2ff989da5fcb9bb7c650b62a47babf2dd37f98a0
X-GitHub-Login: nerusuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thcrap-steam-proton-wrapper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/th/thcrap-steam-proton-wrapper/package.nix b/pkgs/by-name/th/thcrap-steam-proton-wrapper/package.nix
index ff1aa917abae..96b620681664 100644
--- a/pkgs/by-name/th/thcrap-steam-proton-wrapper/package.nix
+++ b/pkgs/by-name/th/thcrap-steam-proton-wrapper/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation {
   version = "0-unstable-2024-04-03";
 
   src = fetchFromGitHub {
-    owner = "tactikauan";
+    owner = "nerusuki";
     repo = "thcrap-steam-proton-wrapper";
     rev = "2b636c3f5f1ce1b9b41f731aa9397aa68d2ce66b";
     hash = "sha256-J2O8F75NMdsxSaNVr8zLf+vLEJE6CHqWQIIscuuJZ3o=";
@@ -44,7 +44,7 @@ stdenv.mkDerivation {
 
   meta = {
     description = "Wrapper script for launching the official Touhou games on Steam with patches through Proton on GNU/Linux";
-    homepage = "https://github.com/tactikauan/thcrap-steam-proton-wrapper";
+    homepage = "https://github.com/nerusuki/thcrap-steam-proton-wrapper";
     license = lib.licenses.unlicense;
     maintainers = with lib.maintainers; [ ashuramaruzxc ];
     platforms = [
