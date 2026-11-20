From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] adminneo: 5.8.0 -> 5.9.1
Date: Fri, 20 Nov 2026 22:05:35 +0000
Message-ID: <591028.patch.f8255d911f99@nixpkgs.nixlore.dev>
In-Reply-To: <591028@nixpkgs.nixlore.dev>
References: <591028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591028/commits/f8255d911f9943f81036212f715540418d7b7065
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 19526ac6abe0e05f2ecf28f927c30356db7c6a61)
---
 pkgs/by-name/ad/adminneo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ad/adminneo/package.nix b/pkgs/by-name/ad/adminneo/package.nix
index 7816502f2cdc..937a33976a78 100644
--- a/pkgs/by-name/ad/adminneo/package.nix
+++ b/pkgs/by-name/ad/adminneo/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "adminneo";
-  version = "5.8.0";
+  version = "5.9.1";
 
   src = fetchFromGitHub {
     owner = "adminneo-org";
     repo = "adminneo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/9U8fhiJ9WykTKVLKIbyG0X5ghDeJG1xOpoIbsxO0/c=";
+    hash = "sha256-CPXCnGEKVdSHbKudpKzpsoYAlbZXhrH0NNTkZqyW59U=";
   };
 
   nativeBuildInputs = [
