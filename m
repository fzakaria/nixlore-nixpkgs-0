From: "transcaffeine" <transcaffeine@finally.coffee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] victoriametrics: 1.157.0 -> 1.158.0
Date: Mon, 07 Dec 2026 21:20:02 +0000
Message-ID: <598934.patch.2cb35eb7a56c@nixpkgs.nixlore.dev>
In-Reply-To: <598934@nixpkgs.nixlore.dev>
References: <598934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598934/commits/2cb35eb7a56c082e492c178d3e71b6dd04ea9e0e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/VictoriaMetrics/VictoriaMetrics/releases/tag/v1.158.0
Full changelog: https://github.com/VictoriaMetrics/VictoriaMetrics/compare/v1.157.0...v1.158.0

(cherry picked from commit 3a346949440691547c238df5739610b5e4d33d2d)
---
 pkgs/by-name/vi/victoriametrics/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/victoriametrics/package.nix b/pkgs/by-name/vi/victoriametrics/package.nix
index 268adfc5becf..dd291edf1828 100644
--- a/pkgs/by-name/vi/victoriametrics/package.nix
+++ b/pkgs/by-name/vi/victoriametrics/package.nix
@@ -15,13 +15,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "VictoriaMetrics";
-  version = "1.157.0";
+  version = "1.158.0";
 
   src = fetchFromGitHub {
     owner = "VictoriaMetrics";
     repo = "VictoriaMetrics";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YZlU8AMmwETC0QwQPnL3RomKrdCTnMJ/KTE9wsXnxko=";
+    hash = "sha256-NjT3jE23WHt+j7I+aw6wJx4+VstrQDwIPfjZ56mPdRo=";
   };
 
   vendorHash = null;
