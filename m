From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.btrfsutil: update homepage
Date: Tue, 02 Jun 2026 09:36:28 +0000
Message-ID: <527068.patch.5d833cec5207@nixpkgs.nixlore.dev>
In-Reply-To: <527068@nixpkgs.nixlore.dev>
References: <527068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527068/commits/5d833cec52078fcea43cdf57a92101ea90158f3a
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/btrfsutil/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/btrfsutil/default.nix b/pkgs/development/python-modules/btrfsutil/default.nix
index 439c7a826bdb..f2b6403ecf99 100644
--- a/pkgs/development/python-modules/btrfsutil/default.nix
+++ b/pkgs/development/python-modules/btrfsutil/default.nix
@@ -45,7 +45,7 @@ buildPythonPackage {
 
   meta = {
     description = "Library for managing Btrfs filesystems";
-    homepage = "https://btrfs.wiki.kernel.org/";
+    homepage = "https://btrfs.readthedocs.io/";
     license = lib.licenses.lgpl21Plus;
     maintainers = with lib.maintainers; [
       raskin
