From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcomps: 0.1.22 -> 0.1.23
Date: Thu, 11 Sep 2025 15:27:10 +0000
Message-ID: <442064.patch.d36f58214d5c@nixpkgs.nixlore.dev>
In-Reply-To: <442064@nixpkgs.nixlore.dev>
References: <442064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442064/commits/d36f58214d5cbbacc61df117065bccacfafec4e7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcomps/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libcomps/package.nix b/pkgs/by-name/li/libcomps/package.nix
index babfc9bb4e59..4de5395ff051 100644
--- a/pkgs/by-name/li/libcomps/package.nix
+++ b/pkgs/by-name/li/libcomps/package.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation rec {
   pname = "libcomps";
-  version = "0.1.22";
+  version = "0.1.23";
 
   outputs = [
     "out"
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
     owner = "rpm-software-management";
     repo = "libcomps";
     rev = version;
-    hash = "sha256-zaUQbMYL9wIzqs3cQwPY1B2UZ7DwkksTxeFugol0FRk=";
+    hash = "sha256-6nX6Oa2ACVALOtXDxjowIGKaziZkGZbtkgZzDfuP4PE=";
   };
 
   patches = [
