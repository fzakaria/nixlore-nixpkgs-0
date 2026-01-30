From: "Oliver Schmidt" <os@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] grub2: bump version to triger re-install
Date: Fri, 30 Jan 2026 09:46:34 +0000
Message-ID: <485269.patch.3a435317480d@nixpkgs.nixlore.dev>
In-Reply-To: <485269@nixpkgs.nixlore.dev>
References: <485269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485269/commits/3a435317480d7973afa8e18d1d982a156dd7ba1d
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
index df2f5876c368..d5bd4f98dcf9 100644
--- a/pkgs/tools/misc/grub/default.nix
+++ b/pkgs/tools/misc/grub/default.nix
@@ -95,7 +95,7 @@ assert !(xenSupport && xenPvhSupport);
 
 stdenv.mkDerivation rec {
   pname = "grub";
-  version = "2.12";
+  version = "2.12.1";
 
   src = fetchgit {
     url = "https://git.savannah.gnu.org/git/grub.git";
