From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubernetes-helm: 4.3.2 -> 4.3.3
Date: Mon, 07 Dec 2026 04:05:55 +0000
Message-ID: <598591.patch.c815dcc95dac@nixpkgs.nixlore.dev>
In-Reply-To: <598591@nixpkgs.nixlore.dev>
References: <598591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598591/commits/c815dcc95dacfa04a9090d7b94cd909b405ba000
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/helm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/helm/default.nix b/pkgs/applications/networking/cluster/helm/default.nix
index 2f6701b20277..b433d36a2607 100644
--- a/pkgs/applications/networking/cluster/helm/default.nix
+++ b/pkgs/applications/networking/cluster/helm/default.nix
@@ -10,13 +10,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "kubernetes-helm";
-  version = "4.3.2";
+  version = "4.3.3";
 
   src = fetchFromGitHub {
     owner = "helm";
     repo = "helm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-l2ogNGy8/AoHhUZ3AAotS4Z3+6VUGF3Q7vNdNWqDI4s=";
+    hash = "sha256-8u4ljh+3Ue6Qggr+/bYjSs9nMLp/FSXK9T1LZjs4IHo=";
   };
 
   vendorHash = "sha256-CgdPLbO+yLfxB6T4tGwyqaNF9J1AdPybjHsvPYbVRfA=";
