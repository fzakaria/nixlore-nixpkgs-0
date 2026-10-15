From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unionfs-fuse: 3.7 -> 3.8
Date: Thu, 15 Oct 2026 01:45:36 +0000
Message-ID: <574218.patch.540a25109309@nixpkgs.nixlore.dev>
In-Reply-To: <574218@nixpkgs.nixlore.dev>
References: <574218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574218/commits/540a251093090dd62756b879263ab7db02443e77
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unionfs-fuse/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unionfs-fuse/package.nix b/pkgs/by-name/un/unionfs-fuse/package.nix
index 5550ce95cf6d..4db1755724ca 100644
--- a/pkgs/by-name/un/unionfs-fuse/package.nix
+++ b/pkgs/by-name/un/unionfs-fuse/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "unionfs-fuse";
-  version = "3.7";
+  version = "3.8";
 
   src = fetchFromGitHub {
     owner = "rpodgorny";
     repo = "unionfs-fuse";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wha1AMwJMbC5rZBE4ybeOmH7Dq4p5YdMJDCT/a3B6cI=";
+    hash = "sha256-G8n0/0W8Lle7EZHFhgXhybPpKSXJLacEDEBsAHwIrNk=";
   };
 
   patches = [
