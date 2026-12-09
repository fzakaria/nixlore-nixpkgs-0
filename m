From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ezstream: 1.0.2 -> 1.1.0
Date: Wed, 09 Dec 2026 13:02:42 +0000
Message-ID: <599820.patch.3166c218e0c6@nixpkgs.nixlore.dev>
In-Reply-To: <599820@nixpkgs.nixlore.dev>
References: <599820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599820/commits/3166c218e0c6900e9b9ee7eaf7bdce5769540a7d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ez/ezstream/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ez/ezstream/package.nix b/pkgs/by-name/ez/ezstream/package.nix
index 02b6ceba1e4c..55acbbfba15f 100644
--- a/pkgs/by-name/ez/ezstream/package.nix
+++ b/pkgs/by-name/ez/ezstream/package.nix
@@ -18,11 +18,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ezstream";
-  version = "1.0.2";
+  version = "1.1.0";
 
   src = fetchurl {
     url = "https://ftp.osuosl.org/pub/xiph/releases/ezstream/ezstream-${finalAttrs.version}.tar.gz";
-    hash = "sha256-Ed6Jf0ValbpYVGvc1AqV072mmGbsX3h5qDsCQSbFTCo=";
+    hash = "sha256-O2sikjOaSFfOLbZYbxWx9ih1+GKkOtVADFN2ZXi4wQw=";
   };
 
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
