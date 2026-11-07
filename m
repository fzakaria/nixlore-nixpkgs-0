From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mimir: 3.2.3 -> 3.2.4
Date: Sat, 07 Nov 2026 00:15:24 +0000
Message-ID: <584211.patch.bbcd102062f0@nixpkgs.nixlore.dev>
In-Reply-To: <584211@nixpkgs.nixlore.dev>
References: <584211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584211/commits/bbcd102062f0b5b5d8f984349c75bac0643e86e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mimir/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mimir/package.nix b/pkgs/by-name/mi/mimir/package.nix
index 621685b210aa..1fe689a11469 100644
--- a/pkgs/by-name/mi/mimir/package.nix
+++ b/pkgs/by-name/mi/mimir/package.nix
@@ -7,13 +7,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "mimir";
-  version = "3.2.3";
+  version = "3.2.4";
 
   src = fetchFromGitHub {
     rev = "mimir-${finalAttrs.version}";
     owner = "grafana";
     repo = "mimir";
-    hash = "sha256-gWf2LI8DzJVY8hZQexfFP1JfRZ6jaYkkXb/oFwvHPbM=";
+    hash = "sha256-BDyOhsx+uHCRRhRkScSkGkS4b4tPgJUKIon/TSswzgs=";
   };
 
   vendorHash = null;
