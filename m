From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-snowflake-exporter: 0-unstable-2026-10-07 -> 0-unstable-2026-11-03
Date: Fri, 06 Nov 2026 21:36:46 +0000
Message-ID: <584164.patch.3f540bb89b17@nixpkgs.nixlore.dev>
In-Reply-To: <584164@nixpkgs.nixlore.dev>
References: <584164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584164/commits/3f540bb89b17d01ed1dc12c5e1b5a1603de0e16f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-snowflake-exporter/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-snowflake-exporter/package.nix b/pkgs/by-name/pr/prometheus-snowflake-exporter/package.nix
index 45d90f5f22fc..e6f709a7ab54 100644
--- a/pkgs/by-name/pr/prometheus-snowflake-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-snowflake-exporter/package.nix
@@ -10,18 +10,18 @@ buildGoModule (finalAttrs: {
   pname = "prometheus-snowflake-exporter";
   # No tagged release upstream (only a moving `latest` tag), so pin the commit and
   # use nixpkgs' unstable versioning. Bump the date + rev on update.
-  version = "0-unstable-2026-10-07";
+  version = "0-unstable-2026-11-03";
 
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "snowflake-prometheus-exporter";
-    rev = "5be547ff96d8c005029dd0e0aec1b894dc5bd042";
-    hash = "sha256-d8p5ju/58VGlyVUuC/eXBJsmoVJ2ubhuM9614hPfszw=";
+    rev = "d86fcde62faa5eed5f77104ec0685f8d689ee8da";
+    hash = "sha256-RKuwUEQiU8pcIEA/XFRC3kt23F/CDMOKiD+Fb8fJb6U=";
   };
 
-  vendorHash = "sha256-boR8MfNAZuEag0ZLWHM3hZMEx7DwEwoy9OiVcLijV1w=";
+  vendorHash = "sha256-q7DBUH2UEkWmuTI8916XjxfOY/yc5Zah7StY4Hb3xrs=";
 
   ldflags = [
     "-s"
