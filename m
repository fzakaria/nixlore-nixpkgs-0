From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mimir: 3.2.2 -> 3.2.3
Date: Mon, 26 Oct 2026 08:43:54 +0000
Message-ID: <579138.patch.5383b31fcc24@nixpkgs.nixlore.dev>
In-Reply-To: <579138@nixpkgs.nixlore.dev>
References: <579138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579138/commits/5383b31fcc244e1bf28d536137d0ae332e1f6acb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mimir/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mimir/package.nix b/pkgs/by-name/mi/mimir/package.nix
index ba8c5a5e1f56..621685b210aa 100644
--- a/pkgs/by-name/mi/mimir/package.nix
+++ b/pkgs/by-name/mi/mimir/package.nix
@@ -7,13 +7,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "mimir";
-  version = "3.2.2";
+  version = "3.2.3";
 
   src = fetchFromGitHub {
     rev = "mimir-${finalAttrs.version}";
     owner = "grafana";
     repo = "mimir";
-    hash = "sha256-Sz6q7Py3iJv8i1Xt9j71uSKztXLR1wwx/MbKXrpQ3AY=";
+    hash = "sha256-gWf2LI8DzJVY8hZQexfFP1JfRZ6jaYkkXb/oFwvHPbM=";
   };
 
   vendorHash = null;
