From: "transcaffeine" <transcaffeine@finally.coffee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] victoriametrics: 1.156.0 -> 1.157.0
Date: Tue, 24 Nov 2026 03:16:24 +0000
Message-ID: <592402.patch.c9b3c3e67f9e@nixpkgs.nixlore.dev>
In-Reply-To: <592402@nixpkgs.nixlore.dev>
References: <592402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592402/commits/c9b3c3e67f9e7d44c2450d4b1f1fa17ade3f0666
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/VictoriaMetrics/VictoriaMetrics/releases/tag/v1.157.0
Full changelog: https://github.com/VictoriaMetrics/VictoriaMetrics/compare/v1.156.0...v1.157.0

(cherry picked from commit fac09b1d7825f79c5e52dff97d174f66d562abdb)
---
 pkgs/by-name/vi/victoriametrics/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/victoriametrics/package.nix b/pkgs/by-name/vi/victoriametrics/package.nix
index 607f758c7b89..268adfc5becf 100644
--- a/pkgs/by-name/vi/victoriametrics/package.nix
+++ b/pkgs/by-name/vi/victoriametrics/package.nix
@@ -15,13 +15,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "VictoriaMetrics";
-  version = "1.156.0";
+  version = "1.157.0";
 
   src = fetchFromGitHub {
     owner = "VictoriaMetrics";
     repo = "VictoriaMetrics";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-J+3D/Ly+bD+ZrAQ/3lNkTikFDfhkaaCAR2YKi7wEf4k=";
+    hash = "sha256-YZlU8AMmwETC0QwQPnL3RomKrdCTnMJ/KTE9wsXnxko=";
   };
 
   vendorHash = null;
