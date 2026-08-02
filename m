From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] adapta-gtk-theme: add emilylange as maintainer
Date: Sun, 02 Aug 2026 22:00:25 +0000
Message-ID: <548594.patch.4a11b901e664@nixpkgs.nixlore.dev>
In-Reply-To: <548594@nixpkgs.nixlore.dev>
References: <548594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548594/commits/4a11b901e664431e7b5d1efcadb1301116792202
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adapta-gtk-theme/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ad/adapta-gtk-theme/package.nix b/pkgs/by-name/ad/adapta-gtk-theme/package.nix
index c9e84709e640..8c5ce9e2ed07 100644
--- a/pkgs/by-name/ad/adapta-gtk-theme/package.nix
+++ b/pkgs/by-name/ad/adapta-gtk-theme/package.nix
@@ -65,6 +65,9 @@ stdenv.mkDerivation (finalAttrs: {
       cc-by-sa-30
     ];
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ romildo ];
+    maintainers = with lib.maintainers; [
+      romildo
+      emilylange
+    ];
   };
 })
