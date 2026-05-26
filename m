From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xlsclients: 1.1.5 -> 1.1.6
Date: Tue, 26 May 2026 16:41:43 +0000
Message-ID: <524506.patch.88364f2148f5@nixpkgs.nixlore.dev>
In-Reply-To: <524506@nixpkgs.nixlore.dev>
References: <524506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524506/commits/88364f2148f5325f7cd6ee4dbe92c15fc5ec1051
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xl/xlsclients/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xl/xlsclients/package.nix b/pkgs/by-name/xl/xlsclients/package.nix
index d2cc35c2e9ca..84c151c49d0b 100644
--- a/pkgs/by-name/xl/xlsclients/package.nix
+++ b/pkgs/by-name/xl/xlsclients/package.nix
@@ -8,11 +8,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xlsclients";
-  version = "1.1.5";
+  version = "1.1.6";
 
   src = fetchurl {
     url = "mirror://xorg/individual/app/xlsclients-${finalAttrs.version}.tar.xz";
-    hash = "sha256-aLruV+cCUKxKd1n7eCIYMfl9iLyOUdzC5k6z+MpWuuM=";
+    hash = "sha256-kJgQo/29AdhHR5B/LAzDLucy53r8iMsxCrudFVsqCAc=";
   };
 
   strictDeps = true;
