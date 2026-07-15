From: "Noah Biewesch" <dev@noahbiewesch.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncthing: add noahbiewesch as maintainer
Date: Wed, 15 Jul 2026 17:14:48 +0000
Message-ID: <542299.patch.918f4e6affec@nixpkgs.nixlore.dev>
In-Reply-To: <542299@nixpkgs.nixlore.dev>
References: <542299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542299/commits/918f4e6affec27ae7fa4aa4e47e035b94d8f8ca4
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syncthing/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sy/syncthing/package.nix b/pkgs/by-name/sy/syncthing/package.nix
index 20238288794d..709ef9512178 100644
--- a/pkgs/by-name/sy/syncthing/package.nix
+++ b/pkgs/by-name/sy/syncthing/package.nix
@@ -119,6 +119,7 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [
       joko
+      noahbiewesch
       peterhoeg
       zainkergaye
     ];
