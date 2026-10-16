From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] victoriametrics: 1.153.0 -> 1.154.0
Date: Fri, 16 Oct 2026 08:46:13 +0000
Message-ID: <574763.patch.ecd47bc738c2@nixpkgs.nixlore.dev>
In-Reply-To: <574763@nixpkgs.nixlore.dev>
References: <574763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574763/commits/ecd47bc738c2e4f1d5bb0a2e624cd0f7a8b76c27
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/VictoriaMetrics/VictoriaMetrics/releases/tag/v1.154.0
(cherry picked from commit 3131d5a2b09dd7ddc70299b03580e19e719f4fc4)
---
 pkgs/by-name/vi/victoriametrics/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/vi/victoriametrics/package.nix b/pkgs/by-name/vi/victoriametrics/package.nix
index c57e0e2cc8ac..442f473361ee 100644
--- a/pkgs/by-name/vi/victoriametrics/package.nix
+++ b/pkgs/by-name/vi/victoriametrics/package.nix
@@ -14,18 +14,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "VictoriaMetrics";
-  version = "1.153.0";
+  version = "1.154.0";
 
   src = fetchFromGitHub {
     owner = "VictoriaMetrics";
     repo = "VictoriaMetrics";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mp6BEoTsG0MJMOEUOVX0NcNlQRYNBKdGADTIlkWfexw=";
+    hash = "sha256-1c9hltpsAg7tHa+h0ROMql6Zc+Q2yTSULBtzf8RPlaE=";
   };
 
   vendorHash = null;
-  # cgo enabled to work around https://github.com/VictoriaMetrics/VictoriaMetrics/issues/11683
-  env.CGO_ENABLED = 1;
 
   subPackages =
     lib.optionals withServer [
