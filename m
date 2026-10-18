From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsysprof-capture: correct platforms
Date: Sun, 18 Oct 2026 05:36:43 +0000
Message-ID: <575492.patch.4ffe34bab356@nixpkgs.nixlore.dev>
In-Reply-To: <575492@nixpkgs.nixlore.dev>
References: <575492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575492/commits/4ffe34bab356624bc48adbdcc070ffac37fa663b
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/sysprof/capture.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/sy/sysprof/capture.nix b/pkgs/by-name/sy/sysprof/capture.nix
index 4b56197d88c0..8ffe83e91d4d 100644
--- a/pkgs/by-name/sy/sysprof/capture.nix
+++ b/pkgs/by-name/sy/sysprof/capture.nix
@@ -35,7 +35,6 @@ stdenv.mkDerivation {
   meta = sysprof.meta // {
     description = "Static library for Sysprof capture data generation";
     license = lib.licenses.bsd2Patent;
-    platforms = lib.platforms.all;
     pkgConfigModules = [ "sysprof-capture-4" ];
   };
 }
