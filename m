From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bangr: 1.6.2 -> 1.6.4
Date: Mon, 09 Mar 2026 13:31:54 +0000
Message-ID: <498230.patch.4fd8d794b703@nixpkgs.nixlore.dev>
In-Reply-To: <498230@nixpkgs.nixlore.dev>
References: <498230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498230/commits/4fd8d794b70308d38b9acaf7cc8dab5ef6d9aa40
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bangr/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/bangr/package.nix b/pkgs/by-name/ba/bangr/package.nix
index 1b04bfae18e5..82956583a917 100644
--- a/pkgs/by-name/ba/bangr/package.nix
+++ b/pkgs/by-name/ba/bangr/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   libx11,
   cairo,
+  cpio,
   lv2,
   libsndfile,
   pkg-config,
@@ -11,20 +12,21 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bangr";
-  version = "1.6.2";
+  version = "1.6.4";
 
   src = fetchFromGitHub {
     owner = "sjaehn";
     repo = "BAngr";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    sha256 = "sha256-tit0lF/LqHu3eAtkJj4lo3FfvArOy56JqjtxrzCLJdo=";
+    sha256 = "sha256-od1UPriojDQHrAWzCYjuNoz27MRGIe+NvntUEFgGGWE=";
   };
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     libx11
     cairo
+    cpio
     lv2
     libsndfile
   ];
