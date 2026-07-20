From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.{automerge,libipldr}: fix build
Date: Mon, 20 Jul 2026 20:58:34 +0000
Message-ID: <543970.patch.a7441b34effb@nixpkgs.nixlore.dev>
In-Reply-To: <543970@nixpkgs.nixlore.dev>
References: <543970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543970/commits/a7441b34effbb0c7e495b3d2c4b9cdb0ceed2b67
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 91c6ece57b21..339fd02ec01c 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -551,6 +551,11 @@ let
       cargo
       rustc
     ];
+    automerge = with pkgs; [
+      cargo
+      cmake
+      rustc
+    ];
     awdb = with pkgs; [
       cargo
       rustc
@@ -706,6 +711,10 @@ let
       cmake
       pkg-config
     ];
+    libipldr = with pkgs; [
+      cargo
+      rustc
+    ];
     lnmixsurv = [ pkgs.gsl ]; # for gsl-config
     lpsymphony = with pkgs; [
       pkg-config
