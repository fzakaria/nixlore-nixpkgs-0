From: "Andrey Albershteyn" <aalbersh@kernel.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xfstests: add alberand as maintainer
Date: Thu, 03 Sep 2026 15:01:33 +0000
Message-ID: <559548.patch.30bbb82768a0@nixpkgs.nixlore.dev>
In-Reply-To: <559548@nixpkgs.nixlore.dev>
References: <559548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559548/commits/30bbb82768a084188a7b7ee51c500314c8e019cb
X-GitHub-Login: alberand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set me as xfstests maintainer.
---
 pkgs/by-name/xf/xfstests/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xf/xfstests/package.nix b/pkgs/by-name/xf/xfstests/package.nix
index 4fe48c53c992..0ab3874adbed 100644
--- a/pkgs/by-name/xf/xfstests/package.nix
+++ b/pkgs/by-name/xf/xfstests/package.nix
@@ -182,7 +182,9 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Torture test suite for filesystems";
     homepage = "https://git.kernel.org/pub/scm/fs/xfs/xfstests-dev.git/";
     license = lib.licenses.gpl2Only;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      alberand
+    ];
     platforms = lib.platforms.linux;
     mainProgram = "xfstests-check";
   };
