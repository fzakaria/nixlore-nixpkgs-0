From: "Oliver Schmidt" <os@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] grub2: bump version to triger re-install
Date: Fri, 30 Jan 2026 11:50:59 +0000
Message-ID: <485299.patch.b8878ddf8a91@nixpkgs.nixlore.dev>
In-Reply-To: <485299@nixpkgs.nixlore.dev>
References: <485299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485299/commits/b8878ddf8a9195decd729c1e27bb28e168b45084
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to install-grub.pl, grub files are only updated (re-installed)
when the package name or version changes. So we update the patch level.
---
 pkgs/tools/misc/grub/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/grub/default.nix b/pkgs/tools/misc/grub/default.nix
index 8b3246d9c857..18721871fc6c 100644
--- a/pkgs/tools/misc/grub/default.nix
+++ b/pkgs/tools/misc/grub/default.nix
@@ -109,7 +109,7 @@ assert lib.asserts.assertMsg (
 
 stdenv.mkDerivation rec {
   pname = "grub";
-  version = "2.12";
+  version = "2.12.1";
 
   src = fetchgit {
     url = "https://git.savannah.gnu.org/git/grub.git";
