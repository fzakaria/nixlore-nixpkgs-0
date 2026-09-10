From: "RumBugen" <vladislavwanner@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] poedit: adopt
Date: Thu, 10 Sep 2026 08:22:09 +0000
Message-ID: <561841.patch.9d0024c4ba61@nixpkgs.nixlore.dev>
In-Reply-To: <561841@nixpkgs.nixlore.dev>
References: <561841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561841/commits/9d0024c4ba610dd2f09ec8ca5c1ffebe39fce933
X-GitHub-Login: RumBugen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/poedit/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/poedit/package.nix b/pkgs/by-name/po/poedit/package.nix
index 10c4574b2ec1..5f9a5099267f 100644
--- a/pkgs/by-name/po/poedit/package.nix
+++ b/pkgs/by-name/po/poedit/package.nix
@@ -91,7 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.poedit.net/";
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ dasj19 ];
+    maintainers = with lib.maintainers; [ RumBugen ];
     # configure: error: GTK+ build of wxWidgets is required
     broken = stdenv.hostPlatform.isDarwin;
   };
