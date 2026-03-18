From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-mysqld-exporter: 0.18.0 -> 0.20.0
Date: Wed, 18 Mar 2026 19:16:29 +0000
Message-ID: <501109.patch.42063798c557@nixpkgs.nixlore.dev>
In-Reply-To: <501109@nixpkgs.nixlore.dev>
References: <501109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501109/commits/42063798c557a39e5374b6735fb659e061342f96
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-mysqld-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-mysqld-exporter/package.nix b/pkgs/by-name/pr/prometheus-mysqld-exporter/package.nix
index 7e80c07f9d02..4c554aa7bce1 100644
--- a/pkgs/by-name/pr/prometheus-mysqld-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-mysqld-exporter/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "mysqld_exporter";
-  version = "0.18.0";
+  version = "0.20.0";
 
   src = fetchFromGitHub {
     owner = "prometheus";
     repo = "mysqld_exporter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uHr9hVjnQx1DIr7ByaqgmR4YOvCYo49+b+Ikh+Vlh+o=";
+    hash = "sha256-EIC6jTYrYtVUSYL0VqCBmKjXrFGX3zP3SvfB6ikBfD4=";
   };
 
-  vendorHash = "sha256-fM3CqyOEKYJOFkEwBE7/yIQEKUUIbBIbmHQp12/psas=";
+  vendorHash = "sha256-tgch9lijU013k39uUN4+RtoKGVjmYQrNz00kfy65ci4=";
 
   ldflags =
     let
