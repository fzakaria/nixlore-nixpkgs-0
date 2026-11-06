From: =?utf-8?q?Quirin_Br=C3=A4ndli?= <qbraendli@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blueman: adopt
Date: Fri, 06 Nov 2026 09:49:32 +0000
Message-ID: <583949.patch.72ae5611dd8e@nixpkgs.nixlore.dev>
In-Reply-To: <583949@nixpkgs.nixlore.dev>
References: <583949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583949/commits/72ae5611dd8eaa4cda67d4c687f17f292affa484
X-GitHub-Login: QF0xB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blueman/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bl/blueman/package.nix b/pkgs/by-name/bl/blueman/package.nix
index 9a3eeae334e4..9cc1e11d49ef 100644
--- a/pkgs/by-name/bl/blueman/package.nix
+++ b/pkgs/by-name/bl/blueman/package.nix
@@ -102,6 +102,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl3;
     platforms = lib.platforms.linux;
     changelog = "https://github.com/blueman-project/blueman/releases/tag/${version}";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ qf0xb ];
   };
 }
