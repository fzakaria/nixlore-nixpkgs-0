From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] rPackages.apcf: add comment
Date: Fri, 10 Jul 2026 20:14:00 +0000
Message-ID: <540492.patch.8062a0fd68f8@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/8062a0fd68f8b95c8cc4651071d7c45fe54725b8
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 0a10574e8ed9..4f33d708e2c0 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -514,7 +514,7 @@ let
       which
     ];
     animation = [ pkgs.which ];
-    apcf = with pkgs; [ geos ];
+    apcf = [ pkgs.geos ]; # for geos-config
     arcgisgeocode = with pkgs; [
       cargo
       rustc
