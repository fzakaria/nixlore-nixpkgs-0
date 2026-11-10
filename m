From: "transcaffeine" <transcaffeine@finally.coffee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] victoriametrics: 1.155.0 -> 1.156.0
Date: Tue, 10 Nov 2026 18:09:35 +0000
Message-ID: <586302.patch.654526b79d7d@nixpkgs.nixlore.dev>
In-Reply-To: <586302@nixpkgs.nixlore.dev>
References: <586302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586302/commits/654526b79d7d351fa16d1b92990aacb8a571e44f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/VictoriaMetrics/VictoriaMetrics/releases/tag/v1.156.0
Full changes: https://github.com/VictoriaMetrics/VictoriaMetrics/compare/v1.155.0...v1.156.0

(cherry picked from commit 279e1e3e5bff3c4abec05257de9def64256b5e60)
---
 pkgs/by-name/vi/victoriametrics/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/victoriametrics/package.nix b/pkgs/by-name/vi/victoriametrics/package.nix
index e27b8d1d1a0e..607f758c7b89 100644
--- a/pkgs/by-name/vi/victoriametrics/package.nix
+++ b/pkgs/by-name/vi/victoriametrics/package.nix
@@ -15,13 +15,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "VictoriaMetrics";
-  version = "1.155.0";
+  version = "1.156.0";
 
   src = fetchFromGitHub {
     owner = "VictoriaMetrics";
     repo = "VictoriaMetrics";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RBu+Z3LuHwoWGDkuYfUdB0VZl3zDaP3rowP759zaTy4=";
+    hash = "sha256-J+3D/Ly+bD+ZrAQ/3lNkTikFDfhkaaCAR2YKi7wEf4k=";
   };
 
   vendorHash = null;
