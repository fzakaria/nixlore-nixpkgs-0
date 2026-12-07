From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pat: 1.0.1 -> 1.1.0
Date: Mon, 07 Dec 2026 04:44:50 +0000
Message-ID: <598601.patch.acc27110ff7a@nixpkgs.nixlore.dev>
In-Reply-To: <598601@nixpkgs.nixlore.dev>
References: <598601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598601/commits/acc27110ff7aede752e26086e1edfe08b592477a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/pat/package.nix b/pkgs/by-name/pa/pat/package.nix
index 33efa05429ff..761629045753 100644
--- a/pkgs/by-name/pa/pat/package.nix
+++ b/pkgs/by-name/pa/pat/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "pat";
-  version = "1.0.1";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "la5nta";
     repo = "pat";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-5pWah0l/JuSh6ZmqPOLXFGkFwzY3avmo2fjHf2N1O6U=";
+    hash = "sha256-ziD+cUZiq5ClkIwVUqgHPm7KxnM13nULTvbReB95Vl0=";
   };
 
-  vendorHash = "sha256-NOqfU58+8ty3xHcwoMd7xRlbHdS11eioAfmBhWMz6cw=";
+  vendorHash = "sha256-tJq0ujAJT8/EJG5thyr5ascvG2qse5bD2u+vl52t7IU=";
 
   ldflags = [
     "-s"
