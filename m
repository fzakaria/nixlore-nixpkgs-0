From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-snowflake-exporter: 0-unstable-2026-11-12 -> 0-unstable-2026-12-07
Date: Thu, 10 Dec 2026 06:21:27 +0000
Message-ID: <600180.patch.00e51731af09@nixpkgs.nixlore.dev>
In-Reply-To: <600180@nixpkgs.nixlore.dev>
References: <600180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600180/commits/00e51731af095ba6b3b6d60e86d5892d5172384e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210062127.SFZp8bPd7zCt_xH2Hgt2oHi4eH_gm3166lBYnzuZXuM@z>

---
 pkgs/by-name/pr/prometheus-snowflake-exporter/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-snowflake-exporter/package.nix b/pkgs/by-name/pr/prometheus-snowflake-exporter/package.nix
index 353181d0ce95..7bf9f65be1a5 100644
--- a/pkgs/by-name/pr/prometheus-snowflake-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-snowflake-exporter/package.nix
@@ -10,18 +10,18 @@ buildGoModule (finalAttrs: {
   pname = "prometheus-snowflake-exporter";
   # No tagged release upstream (only a moving `latest` tag), so pin the commit and
   # use nixpkgs' unstable versioning. Bump the date + rev on update.
-  version = "0-unstable-2026-11-12";
+  version = "0-unstable-2026-12-07";
 
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "snowflake-prometheus-exporter";
-    rev = "4a87f633ca0d63aadc50baed553cc04d89b0b9e0";
-    hash = "sha256-eTgtdWo8S6L9/4gdawaXUzQWrMnhUOqmrQEfuKHVWWE=";
+    rev = "a19f1190785d4f0578cd2b5b60d10ce30076a2a0";
+    hash = "sha256-pbE5SRjIiXP+RXK/ijxbjcYdFfH0tCCgvhlwYngSmrA=";
   };
 
-  vendorHash = "sha256-QukE6bYvEo98kSJ3Qjnj+cPOjo4XhFSY3bs2guf7bjE=";
+  vendorHash = "sha256-EaXWtxxLIZw2D727WQV9IN/IUPmXP7zg9NSRsmNX8Ts=";
 
   ldflags = [
     "-s"
