From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-mysqld-exporter: 0.20.0 -> 0.21.0
Date: Fri, 23 Oct 2026 07:07:43 +0000
Message-ID: <577691.patch.113c8d8e5b9c@nixpkgs.nixlore.dev>
In-Reply-To: <577691@nixpkgs.nixlore.dev>
References: <577691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577691/commits/113c8d8e5b9c9fc1a74eff5447f7957b772801ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-mysqld-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-mysqld-exporter/package.nix b/pkgs/by-name/pr/prometheus-mysqld-exporter/package.nix
index 4c554aa7bce1..c9e4cc20f78e 100644
--- a/pkgs/by-name/pr/prometheus-mysqld-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-mysqld-exporter/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "mysqld_exporter";
-  version = "0.20.0";
+  version = "0.21.0";
 
   src = fetchFromGitHub {
     owner = "prometheus";
     repo = "mysqld_exporter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EIC6jTYrYtVUSYL0VqCBmKjXrFGX3zP3SvfB6ikBfD4=";
+    hash = "sha256-82Gw86+hg/36Xucj8OhuDT710sxJv1xsfn7N+ZTJz8M=";
   };
 
-  vendorHash = "sha256-tgch9lijU013k39uUN4+RtoKGVjmYQrNz00kfy65ci4=";
+  vendorHash = "sha256-88vOKX12mbKSOq9acmmlEduVm//OYoA+thkr9fZF6LA=";
 
   ldflags =
     let
