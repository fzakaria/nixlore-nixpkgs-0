From: "Schweber" <64630479+Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hdrop: 0.7.8 -> 0.7.9
Date: Sun, 15 Feb 2026 16:29:26 +0000
Message-ID: <490736.patch.048fa6da97c3@nixpkgs.nixlore.dev>
In-Reply-To: <490736@nixpkgs.nixlore.dev>
References: <490736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490736/commits/048fa6da97c39d71af2d5efbcccbadaaa9c0f778
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdrop/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hd/hdrop/package.nix b/pkgs/by-name/hd/hdrop/package.nix
index 3d5a8b7d237a..c100ef08ecf0 100644
--- a/pkgs/by-name/hd/hdrop/package.nix
+++ b/pkgs/by-name/hd/hdrop/package.nix
@@ -1,5 +1,6 @@
 {
   coreutils,
+  curl,
   fetchFromGitHub,
   gawk,
   hyprland,
@@ -15,13 +16,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "hdrop";
-  version = "0.7.8";
+  version = "0.7.9";
 
   src = fetchFromGitHub {
     owner = "Schweber";
     repo = "hdrop";
     rev = "v${version}";
-    hash = "sha256-JlfSGJBN3aJnZcN8aY464mmADP5boenGQzOxv2sswGc=";
+    hash = "sha256-Z8jtuO1GTk7md9iXOiE2poAY1D9YOIqzSlEY7Eai/pg=";
   };
 
   nativeBuildInputs = [
@@ -37,6 +38,7 @@ stdenvNoCC.mkDerivation rec {
         lib.makeBinPath (
           [
             coreutils
+            curl
             util-linux
             jq
             libnotify
