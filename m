From: "Dennis Eriksen" <d@ennis.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] file-rename: 0.20 -> 2.02
Date: Thu, 27 Aug 2026 12:32:20 +0000
Message-ID: <557035.patch.25320683f4f5@nixpkgs.nixlore.dev>
In-Reply-To: <557035@nixpkgs.nixlore.dev>
References: <557035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557035/commits/25320683f4f59aaa5f8412e03dcc3a51f0593f90
X-GitHub-Login: dennisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: ChatGPT (GPT-5.6 Sol)
---
 pkgs/by-name/fi/file-rename/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fi/file-rename/package.nix b/pkgs/by-name/fi/file-rename/package.nix
index fb5051ef3594..eb83e95807bd 100644
--- a/pkgs/by-name/fi/file-rename/package.nix
+++ b/pkgs/by-name/fi/file-rename/package.nix
@@ -3,14 +3,16 @@
   fetchurl,
   perlPackages,
 }:
-
+let
+  version = "2.02";
+in
 perlPackages.buildPerlPackage {
   pname = "File-Rename";
-  version = "0.20";
+  inherit version;
 
   src = fetchurl {
-    url = "mirror://cpan/authors/id/R/RM/RMBARKER/File-Rename-0.20.tar.gz";
-    sha256 = "1cf6xx2hiy1xalp35fh8g73j67r0w0g66jpcbc6971x9jbm7bvjy";
+    url = "mirror://cpan/authors/id/R/RM/RMBARKER/File-Rename-${version}.tar.gz";
+    hash = "sha256-U3tggAi2gTba4Li9Gv5eq3UmS7ZLsXg57mW9tHTFIN8=";
   };
 
   meta = {
