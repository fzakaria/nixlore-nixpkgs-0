From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.SMTrackR: fix build
Date: Sun, 25 Oct 2026 20:51:43 +0000
Message-ID: <578973.patch.e43af6aebe11@nixpkgs.nixlore.dev>
In-Reply-To: <578973@nixpkgs.nixlore.dev>
References: <578973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578973/commits/e43af6aebe11bb3bb134fc967099bfb2cb212969
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build works, but not sure about the package (uses BiocFileCache)
---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 7a23f7e7c917..f2a1f8c361d6 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2074,6 +2074,7 @@ let
     "R_filesets"
     "R_rsp"
     "Rogue"
+    "SMTrackR"
     "ShinyQuickStarter"
     "SpatialDecon"
     "TBRDist"
