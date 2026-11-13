From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubernetes-helm: 4.3.1 -> 4.3.2
Date: Fri, 13 Nov 2026 11:15:06 +0000
Message-ID: <587613.patch.929dc04d9773@nixpkgs.nixlore.dev>
In-Reply-To: <587613@nixpkgs.nixlore.dev>
References: <587613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587613/commits/929dc04d9773b7eb35f4a03751e8a0b1c95cf679
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/helm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/helm/default.nix b/pkgs/applications/networking/cluster/helm/default.nix
index df3b4aecb706..2f6701b20277 100644
--- a/pkgs/applications/networking/cluster/helm/default.nix
+++ b/pkgs/applications/networking/cluster/helm/default.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "kubernetes-helm";
-  version = "4.3.1";
+  version = "4.3.2";
 
   src = fetchFromGitHub {
     owner = "helm";
     repo = "helm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XbRqZWsr012zT6dXumg4YShsjXeVNt6Qk52ttEFm/Oo=";
+    hash = "sha256-l2ogNGy8/AoHhUZ3AAotS4Z3+6VUGF3Q7vNdNWqDI4s=";
   };
 
-  vendorHash = "sha256-yjiKKAB+IoY3mn0Ae4ITKU4yPNuZhX7Y9Ct1LEZj5zQ=";
+  vendorHash = "sha256-CgdPLbO+yLfxB6T4tGwyqaNF9J1AdPybjHsvPYbVRfA=";
 
   subPackages = [ "cmd/helm" ];
   ldflags = [
