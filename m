From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghorg: 1.11.15 -> 1.11.16
Date: Sat, 03 Oct 2026 14:20:12 +0000
Message-ID: <569848.patch.98a8e6ab5b82@nixpkgs.nixlore.dev>
In-Reply-To: <569848@nixpkgs.nixlore.dev>
References: <569848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569848/commits/98a8e6ab5b820777c63148334e8d058574a5ecd7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghorg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gh/ghorg/package.nix b/pkgs/by-name/gh/ghorg/package.nix
index 13bf69b4174d..6fa76428045d 100644
--- a/pkgs/by-name/gh/ghorg/package.nix
+++ b/pkgs/by-name/gh/ghorg/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "ghorg";
-  version = "1.11.15";
+  version = "1.11.16";
 
   src = fetchFromGitHub {
     owner = "gabrie30";
     repo = "ghorg";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Kf7ROPogVBRNujd63UEQCV9wBglGMO3gZdMaYam4hX4=";
+    hash = "sha256-gjEwl1MbITsXY6lSd18hJYOoZGYi6k4APiHeSdmnQYQ=";
   };
 
   doCheck = false;
