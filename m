From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libgphoto2: add meta.changelog
Date: Wed, 03 Jun 2026 06:03:15 +0000
Message-ID: <527420.patch.7cb1a09cab72@nixpkgs.nixlore.dev>
In-Reply-To: <527420@nixpkgs.nixlore.dev>
References: <527420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527420/commits/7cb1a09cab72549a38f40f14081227406353ec8f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ca1039b26670a845f74fef44d26ee54129524e08)
---
 pkgs/by-name/li/libgphoto2/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libgphoto2/package.nix b/pkgs/by-name/li/libgphoto2/package.nix
index 505890546123..3e8043371f34 100644
--- a/pkgs/by-name/li/libgphoto2/package.nix
+++ b/pkgs/by-name/li/libgphoto2/package.nix
@@ -73,6 +73,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     homepage = "http://www.gphoto.org/proj/libgphoto2/";
+    changelog = "https://github.com/gphoto/libgphoto2/blob/${src.tag}/NEWS";
     description = "Library for accessing digital cameras";
     longDescription = ''
       This is the library backend for gphoto2. It contains the code for PTP,
