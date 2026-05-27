From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libabw: 0.1.3 -> 0.1.4
Date: Wed, 27 May 2026 03:35:04 +0000
Message-ID: <524676.patch.0c873241f765@nixpkgs.nixlore.dev>
In-Reply-To: <524676@nixpkgs.nixlore.dev>
References: <524676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524676/commits/0c873241f765f004694163bac6241a881803efbd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libabw/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libabw/package.nix b/pkgs/by-name/li/libabw/package.nix
index f2f91e72f382..fee5c763aaf8 100644
--- a/pkgs/by-name/li/libabw/package.nix
+++ b/pkgs/by-name/li/libabw/package.nix
@@ -14,11 +14,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libabw";
-  version = "0.1.3";
+  version = "0.1.4";
 
   src = fetchurl {
     url = "https://dev-www.libreoffice.org/src/libabw/libabw-${finalAttrs.version}.tar.xz";
-    sha256 = "1vbfrmnvib3cym0yyyabnd8xpx4f7wp20vnn09s6dln347fajqz7";
+    sha256 = "sha256-+iaFo0QNpuA6Zqd4SA2Ty5X2Bk5FQeWONzl2gHYP1qA=";
   };
 
   # Boost 1.59 compatibility fix
