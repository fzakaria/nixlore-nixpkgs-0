From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imsprog: 1.9.1 -> 1.9.2
Date: Thu, 12 Nov 2026 09:17:05 +0000
Message-ID: <587076.patch.0d70416e93db@nixpkgs.nixlore.dev>
In-Reply-To: <587076@nixpkgs.nixlore.dev>
References: <587076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587076/commits/0d70416e93db69aa490b46160efd9e812a572e4f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imsprog/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/imsprog/package.nix b/pkgs/by-name/im/imsprog/package.nix
index aa408676e3d6..eeb92e841f99 100644
--- a/pkgs/by-name/im/imsprog/package.nix
+++ b/pkgs/by-name/im/imsprog/package.nix
@@ -19,13 +19,13 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "imsprog";
-  version = "1.9.1";
+  version = "1.9.2";
 
   src = fetchFromGitHub {
     owner = "bigbigmdm";
     repo = "IMSProg";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-K7biDYnWl4wbQ2t69x5X7/Cz/bWUvWlDeDOeNKrjCTg=";
+    hash = "sha256-pqbsOh2jkoskNAIPmg1dxKulqBaX9bzQFew8bN+lMBs=";
   };
 
   env.LC_ALL = "C.UTF-8";
