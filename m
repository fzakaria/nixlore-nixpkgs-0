From: "evolve" <elivanoa5@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] local-content-share: 32 -> 33
Date: Mon, 15 Sep 2025 09:23:20 +0000
Message-ID: <443107.patch.57c72de93ca8@nixpkgs.nixlore.dev>
In-Reply-To: <443107@nixpkgs.nixlore.dev>
References: <443107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443107/commits/57c72de93ca8bdfea2f1001188a21354f4a53b43
X-GitHub-Login: e-v-o-l-v-e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f01566507827470e07aa100508bf258fd6dc116b)
---
 pkgs/by-name/lo/local-content-share/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lo/local-content-share/package.nix b/pkgs/by-name/lo/local-content-share/package.nix
index 2bc7e31e98b1..612aa0fe6280 100644
--- a/pkgs/by-name/lo/local-content-share/package.nix
+++ b/pkgs/by-name/lo/local-content-share/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "local-content-share";
-  version = "32";
+  version = "33";
 
   src = fetchFromGitHub {
     owner = "Tanq16";
     repo = "local-content-share";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2TgamuHDASwSKshPkNLAnwnnCU23SvdXWv6sU++yBII=";
+    hash = "sha256-ov7FiqznBQbp0YIi0DNTpsFvP4ui1GNtxXGIPGyvs+k=";
   };
 
   vendorHash = null;
