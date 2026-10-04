From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-backgroundremoval: fix license
Date: Sun, 04 Oct 2026 14:44:28 +0000
Message-ID: <570171.patch.85072b62a8d1@nixpkgs.nixlore.dev>
In-Reply-To: <570171@nixpkgs.nixlore.dev>
References: <570171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570171/commits/85072b62a8d1bf4e4e2496611c69a4fdef31e041
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 .../video/obs-studio/plugins/obs-backgroundremoval/package.nix  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/package.nix
index d325aa8891aa..2a5f24005c7b 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/package.nix
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
       randomizedcoder
       zahrun
     ];
-    license = lib.licenses.mit;
+    license = lib.licenses.gpl3Plus;
     inherit (obs-studio.meta) platforms;
   };
 }
