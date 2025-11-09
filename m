From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.GeoFIS: add missing deps
Date: Sun, 09 Nov 2025 19:22:11 +0000
Message-ID: <460124.patch.1389146bcd13@nixpkgs.nixlore.dev>
In-Reply-To: <460124@nixpkgs.nixlore.dev>
References: <460124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460124/commits/1389146bcd13e6497e93db90d60d041b0ce920dd
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 26b4c3f1f66d..0d5783df5cf3 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1132,6 +1132,10 @@ let
       proj.dev
       sqlite.dev
     ];
+    GeoFIS = with pkgs; [
+      mpfr.dev
+      gmp.dev
+    ];
     mitoClone2 = with pkgs; [
       xz.dev
       bzip2.dev
