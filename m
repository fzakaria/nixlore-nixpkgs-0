From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-snowflake-exporter: 0-unstable-2026-11-03 -> 0-unstable-2026-11-12
Date: Wed, 18 Nov 2026 23:14:54 +0000
Message-ID: <590146.patch.011b817255dd@nixpkgs.nixlore.dev>
In-Reply-To: <590146@nixpkgs.nixlore.dev>
References: <590146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590146/commits/011b817255ddcc589251f3eed93b6c1c33e1483a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-snowflake-exporter/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-snowflake-exporter/package.nix b/pkgs/by-name/pr/prometheus-snowflake-exporter/package.nix
index e6f709a7ab54..353181d0ce95 100644
--- a/pkgs/by-name/pr/prometheus-snowflake-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-snowflake-exporter/package.nix
@@ -10,18 +10,18 @@ buildGoModule (finalAttrs: {
   pname = "prometheus-snowflake-exporter";
   # No tagged release upstream (only a moving `latest` tag), so pin the commit and
   # use nixpkgs' unstable versioning. Bump the date + rev on update.
-  version = "0-unstable-2026-11-03";
+  version = "0-unstable-2026-11-12";
 
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "snowflake-prometheus-exporter";
-    rev = "d86fcde62faa5eed5f77104ec0685f8d689ee8da";
-    hash = "sha256-RKuwUEQiU8pcIEA/XFRC3kt23F/CDMOKiD+Fb8fJb6U=";
+    rev = "4a87f633ca0d63aadc50baed553cc04d89b0b9e0";
+    hash = "sha256-eTgtdWo8S6L9/4gdawaXUzQWrMnhUOqmrQEfuKHVWWE=";
   };
 
-  vendorHash = "sha256-q7DBUH2UEkWmuTI8916XjxfOY/yc5Zah7StY4Hb3xrs=";
+  vendorHash = "sha256-QukE6bYvEo98kSJ3Qjnj+cPOjo4XhFSY3bs2guf7bjE=";
 
   ldflags = [
     "-s"
