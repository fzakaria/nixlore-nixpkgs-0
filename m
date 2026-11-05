From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clingcon: 5.2.1 -> 5.2.2
Date: Thu, 05 Nov 2026 15:56:11 +0000
Message-ID: <583668.patch.748e4c5dedb5@nixpkgs.nixlore.dev>
In-Reply-To: <583668@nixpkgs.nixlore.dev>
References: <583668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583668/commits/748e4c5dedb52f97bf52302b156f22ec08f23273
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clingcon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clingcon/package.nix b/pkgs/by-name/cl/clingcon/package.nix
index 53d0cbdd2a9c..5028e43aca11 100644
--- a/pkgs/by-name/cl/clingcon/package.nix
+++ b/pkgs/by-name/cl/clingcon/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "clingcon";
-  version = "5.2.1";
+  version = "5.2.2";
 
   src = fetchFromGitHub {
     owner = "potassco";
     repo = "clingcon";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-R2kgcw8VUwhOdvPXnsahT5gnoUd5DXLqfdH++8rFoAA=";
+    sha256 = "sha256-ZHqEMD/jDLdFmupH1PyxKvuXvV6wVtwVJjoCe8RJ734=";
   };
 
   postPatch = ''
