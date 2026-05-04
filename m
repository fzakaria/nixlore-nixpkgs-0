From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/motioneye: use ffmpeg-headless
Date: Mon, 04 May 2026 00:28:50 +0000
Message-ID: <516285.patch.3d38296a2f7a@nixpkgs.nixlore.dev>
In-Reply-To: <516285@nixpkgs.nixlore.dev>
References: <516285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516285/commits/3d38296a2f7a43bd61c80b4a044ef854a1813d98
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/video/motioneye.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/video/motioneye.nix b/nixos/modules/services/video/motioneye.nix
index 0dc5ad21bf54..6a8c2a01cf1a 100644
--- a/nixos/modules/services/video/motioneye.nix
+++ b/nixos/modules/services/video/motioneye.nix
@@ -15,7 +15,7 @@ in
     packages = {
       motioneye = lib.mkPackageOption pkgs "motioneye" { };
       motion = lib.mkPackageOption pkgs "motion" { };
-      ffmpeg = lib.mkPackageOption pkgs "ffmpeg" { };
+      ffmpeg = lib.mkPackageOption pkgs "ffmpeg-headless" { };
     };
 
     user = lib.mkOption {
