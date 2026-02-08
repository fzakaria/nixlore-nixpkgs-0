From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ladybird: 0-unstable-2026-01-31 -> 0-unstable-2026-02-07
Date: Sun, 08 Feb 2026 20:52:36 +0000
Message-ID: <488458.patch.65cf2b2612ca@nixpkgs.nixlore.dev>
In-Reply-To: <488458@nixpkgs.nixlore.dev>
References: <488458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488458/commits/65cf2b2612ca1b41e6237107546cbd5420eaefe5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e1c71a1a908733c12a1c885b2cc7e2df6ed54ca3)
---
 pkgs/by-name/la/ladybird/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
index 03f3d594b5e7..b044091fe682 100644
--- a/pkgs/by-name/la/ladybird/package.nix
+++ b/pkgs/by-name/la/ladybird/package.nix
@@ -36,13 +36,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ladybird";
-  version = "0-unstable-2026-01-31";
+  version = "0-unstable-2026-02-07";
 
   src = fetchFromGitHub {
     owner = "LadybirdBrowser";
     repo = "ladybird";
-    rev = "ea855d2baff7087e86996d1c687427204b453cb5";
-    hash = "sha256-egLY8z+puxYADFLi5wOPpNCRKhQ35kid0JK7sX5+PTo=";
+    rev = "ba5c254fdef7d88e1c0dcb74a362da16ffc4a153";
+    hash = "sha256-Bp+32jd86cScT5PV+hzKXp7WED7OSrpnnzTSb7Etefw=";
   };
 
   postPatch = ''
