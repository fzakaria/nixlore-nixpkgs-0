From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.ceres: fix build
Date: Tue, 08 Dec 2026 09:41:51 +0000
Message-ID: <599142.patch.d0574d2da2dd@nixpkgs.nixlore.dev>
In-Reply-To: <599142@nixpkgs.nixlore.dev>
References: <599142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599142/commits/d0574d2da2ddf7765a487482271e22be83fdf97b
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 3c1163538ad5..5c948dec1222 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -662,6 +662,10 @@ let
       cargo
       rustc
     ];
+    ceres = with pkgs; [
+      cmake
+      which
+    ];
     chebpol = [ pkgs.pkg-config ];
     churon = with pkgs; [
       cargo
