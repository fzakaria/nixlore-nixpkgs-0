From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] victorialogs: 1.53.0 -> 1.54.0
Date: Sun, 15 Nov 2026 06:06:33 +0000
Message-ID: <588484.patch.03a4d1044fc3@nixpkgs.nixlore.dev>
In-Reply-To: <588484@nixpkgs.nixlore.dev>
References: <588484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588484/commits/03a4d1044fc3931b95d8f764a1426ac3d472c221
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/victorialogs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/victorialogs/package.nix b/pkgs/by-name/vi/victorialogs/package.nix
index 317c89d7aa8f..2795d9084644 100644
--- a/pkgs/by-name/vi/victorialogs/package.nix
+++ b/pkgs/by-name/vi/victorialogs/package.nix
@@ -10,13 +10,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "VictoriaLogs";
-  version = "1.53.0";
+  version = "1.54.0";
 
   src = fetchFromGitHub {
     owner = "VictoriaMetrics";
     repo = "VictoriaLogs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vNoXwez+NIpFGGaTrYQ8rqM1MloFWN31hqAXhcr7VC8=";
+    hash = "sha256-GyMbmWKBYdTSKdjvTLVI+YbPu/aFcwS1sMFZQ5p3Mec=";
   };
 
   vendorHash = null;
