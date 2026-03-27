From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] test-drive: 0.5.0 -> 0.6.1
Date: Fri, 27 Mar 2026 12:55:00 +0000
Message-ID: <504095.patch.9d51f95a057b@nixpkgs.nixlore.dev>
In-Reply-To: <504095@nixpkgs.nixlore.dev>
References: <504095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504095/commits/9d51f95a057b1c62773b139f15c275c4f5074e95
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/test-drive/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/test-drive/package.nix b/pkgs/by-name/te/test-drive/package.nix
index b4eca02f6c01..704ab38a62b1 100644
--- a/pkgs/by-name/te/test-drive/package.nix
+++ b/pkgs/by-name/te/test-drive/package.nix
@@ -19,13 +19,13 @@ assert (
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "test-drive";
-  version = "0.5.0";
+  version = "0.6.1";
 
   src = fetchFromGitHub {
     owner = "fortran-lang";
     repo = "test-drive";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-xRx8ErIN9xjxZt/nEsdIQkIGFRltuELdlI8lXA+M030=";
+    hash = "sha256-G6PmVnZtiuWPTTXPmKlwYmIyMLbmxijF/Bjx0ShQ0fQ=";
   };
 
   patches = [
