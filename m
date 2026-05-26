From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] python3Packages.mlx-{bin,metal}: add booxter as maintainer
Date: Tue, 26 May 2026 15:35:50 +0000
Message-ID: <524484.patch.d33463b40505@nixpkgs.nixlore.dev>
In-Reply-To: <524484@nixpkgs.nixlore.dev>
References: <524484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524484/commits/d33463b40505ddde0edde1461e1429967f2aabad
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mlx/bin.nix   | 5 ++++-
 pkgs/development/python-modules/mlx/metal.nix | 5 ++++-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mlx/bin.nix b/pkgs/development/python-modules/mlx/bin.nix
index e998ba830cea..6e117b831c89 100644
--- a/pkgs/development/python-modules/mlx/bin.nix
+++ b/pkgs/development/python-modules/mlx/bin.nix
@@ -85,7 +85,10 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/ml-explore/mlx";
     changelog = "https://github.com/ml-explore/mlx/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ kinnrai ];
+    maintainers = with lib.maintainers; [
+      booxter
+      kinnrai
+    ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     platforms = [ "aarch64-darwin" ];
   };
diff --git a/pkgs/development/python-modules/mlx/metal.nix b/pkgs/development/python-modules/mlx/metal.nix
index 0b687e1af09d..297b1220bf06 100644
--- a/pkgs/development/python-modules/mlx/metal.nix
+++ b/pkgs/development/python-modules/mlx/metal.nix
@@ -31,7 +31,10 @@ buildPythonPackage rec {
     homepage = "https://github.com/ml-explore/mlx";
     changelog = "https://github.com/ml-explore/mlx/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ kinnrai ];
+    maintainers = with lib.maintainers; [
+      booxter
+      kinnrai
+    ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     platforms = [ "aarch64-darwin" ];
   };
