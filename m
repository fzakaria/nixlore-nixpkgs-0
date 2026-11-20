From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubernetes-helmPlugins.helm-schema: 2.6.0 -> 2.6.1
Date: Fri, 20 Nov 2026 00:21:46 +0000
Message-ID: <590679.patch.a45431fb2b2c@nixpkgs.nixlore.dev>
In-Reply-To: <590679@nixpkgs.nixlore.dev>
References: <590679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590679/commits/a45431fb2b2c45d0464f981291906f894698b3de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/helm/plugins/helm-schema.nix         | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-schema.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-schema.nix
index c5b0a618c4aa..ed9fc69c73f4 100644
--- a/pkgs/applications/networking/cluster/helm/plugins/helm-schema.nix
+++ b/pkgs/applications/networking/cluster/helm/plugins/helm-schema.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "helm-schema";
-  version = "2.6.0";
+  version = "2.6.1";
 
   src = fetchFromGitHub {
     owner = "losisin";
     repo = "helm-values-schema-json";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DTxVVf8p9IHYPIC5TevnvvLWTQx2VIy3WNPXSczTkSs=";
+    hash = "sha256-E8GCjW8XTSOho3+Rx9IxmyHzY0jrKxNNP7KZ5UTHeyc=";
   };
 
-  vendorHash = "sha256-XSaTTzSoKnwoiZu/FqHYOas6dMtr5C4+F5jy4FX1ot8=";
+  vendorHash = "sha256-T/EYDzgYDM/TDkXFhkvxCeMWpD5sgdpjL15Hqu494Yc=";
 
   ldflags = [
     "-s"
