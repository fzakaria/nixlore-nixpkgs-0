From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/26] rPackages.{jiebaRS,jsslintr,koopman_dmd}: fix build
Date: Tue, 20 Oct 2026 12:02:53 +0000
Message-ID: <576371.patch.f04016beaab1@nixpkgs.nixlore.dev>
In-Reply-To: <576371@nixpkgs.nixlore.dev>
References: <576371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576371/commits/f04016beaab13131538c4517441f57bd69167416
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 6f3be9cbd61d..7ea673d76a0c 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -802,6 +802,18 @@ let
     ];
     jSDM = [ pkgs.gsl ]; # for gsl-config
     jack = [ pkgs.pkg-config ];
+    jiebaRS = with pkgs; [
+      cargo
+      rustc
+    ];
+    jsslintr = with pkgs; [
+      cargo
+      rustc
+    ];
+    koopman_dmd = with pkgs; [
+      cargo
+      rustc
+    ];
     kza = [ pkgs.pkg-config ];
     libdeflate = with pkgs; [
       cmake
