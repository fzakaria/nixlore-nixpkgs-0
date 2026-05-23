From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xbase: add tbutter as maintainer
Date: Sat, 23 May 2026 14:42:36 +0000
Message-ID: <523385.patch.e7048ced443a@nixpkgs.nixlore.dev>
In-Reply-To: <523385@nixpkgs.nixlore.dev>
References: <523385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523385/commits/e7048ced443a9b3ef58db23c8749197476f2a2ef
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xb/xbase/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xb/xbase/package.nix b/pkgs/by-name/xb/xbase/package.nix
index e3f9225af75b..e149e9f0ecf6 100644
--- a/pkgs/by-name/xb/xbase/package.nix
+++ b/pkgs/by-name/xb/xbase/package.nix
@@ -37,6 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://sourceforge.net/projects/xdb/";
     description = "C++ class library formerly known as XDB";
+    maintainers = with lib.maintainers; [ tbutter ];
     platforms = lib.platforms.linux;
     license = lib.licenses.lgpl2;
   };
