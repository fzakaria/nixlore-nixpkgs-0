From: "Amaan Qureshi" <git@amaanq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vanilla-dmz: add amaanq to maintainers
Date: Tue, 27 Jan 2026 06:24:01 +0000
Message-ID: <484289.patch.485fd7010002@nixpkgs.nixlore.dev>
In-Reply-To: <484289@nixpkgs.nixlore.dev>
References: <484289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484289/commits/485fd70100021c5cfe9a50c7ee0601af7706c849
X-GitHub-Login: amaanq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vanilla-dmz/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/va/vanilla-dmz/package.nix b/pkgs/by-name/va/vanilla-dmz/package.nix
index 301c153955b5..9cffc7ebbe60 100644
--- a/pkgs/by-name/va/vanilla-dmz/package.nix
+++ b/pkgs/by-name/va/vanilla-dmz/package.nix
@@ -70,6 +70,6 @@ stdenvNoCC.mkDerivation rec {
     description = "Style neutral scalable cursor theme";
     platforms = lib.platforms.all;
     license = lib.licenses.cc-by-sa-30;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ amaanq ];
   };
 }
