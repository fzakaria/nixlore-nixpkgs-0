From: "transcaffeine" <transcaffeine@finally.coffee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] victoriametrics: 1.134.0 -> 1.135.0
Date: Mon, 02 Feb 2026 16:31:12 +0000
Message-ID: <486322.patch.a426ff97174d@nixpkgs.nixlore.dev>
In-Reply-To: <486322@nixpkgs.nixlore.dev>
References: <486322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486322/commits/a426ff97174dbdb95b433097606996d6b54e0984
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/VictoriaMetrics/VictoriaMetrics/releases/tag/v1.135.0
Changelog: https://github.com/VictoriaMetrics/VictoriaMetrics/compare/v1.134.0...v1.135.0

(cherry picked from commit 7f40e48c01c1c893e1172da9a286c6d0d26e256f)
---
 pkgs/by-name/vi/victoriametrics/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/victoriametrics/package.nix b/pkgs/by-name/vi/victoriametrics/package.nix
index 2840fd26da46..cc15b1ca0627 100644
--- a/pkgs/by-name/vi/victoriametrics/package.nix
+++ b/pkgs/by-name/vi/victoriametrics/package.nix
@@ -13,13 +13,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "VictoriaMetrics";
-  version = "1.134.0";
+  version = "1.135.0";
 
   src = fetchFromGitHub {
     owner = "VictoriaMetrics";
     repo = "VictoriaMetrics";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-66iiAxm9vtBgDeZQ6g5B6uGTkv4k0nX3uTUEV6UwmWE=";
+    hash = "sha256-sQjha7ZVR/hFllN+vWd58eVjLR70axtKqOYu4SelwQM=";
   };
 
   vendorHash = null;
