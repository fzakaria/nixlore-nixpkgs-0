From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 65/82] rPackages.GeoFIS: add missing deps
Date: Fri, 31 Oct 2025 23:06:43 +0000
Message-ID: <457385.patch.1389146bcd13@nixpkgs.nixlore.dev>
In-Reply-To: <457385@nixpkgs.nixlore.dev>
References: <457385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457385/commits/1389146bcd13e6497e93db90d60d041b0ce920dd
X-GitHub-Login: jbedo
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
