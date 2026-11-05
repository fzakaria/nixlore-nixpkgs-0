From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adminneo: 5.8.0 -> 5.9.1
Date: Thu, 05 Nov 2026 07:19:01 +0000
Message-ID: <583493.patch.19526ac6abe0@nixpkgs.nixlore.dev>
In-Reply-To: <583493@nixpkgs.nixlore.dev>
References: <583493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583493/commits/19526ac6abe0e05f2ecf28f927c30356db7c6a61
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
