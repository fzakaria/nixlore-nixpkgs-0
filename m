From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] quick-webapps: add HeitorAugustoLN as a maintainer
Date: Sat, 01 Nov 2025 15:14:58 +0000
Message-ID: <457561.patch.70d1b1ea9998@nixpkgs.nixlore.dev>
In-Reply-To: <457561@nixpkgs.nixlore.dev>
References: <457561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457561/commits/70d1b1ea999874f2536f4ccdbd4cc7f1901fd9c9
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quick-webapps/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/qu/quick-webapps/package.nix b/pkgs/by-name/qu/quick-webapps/package.nix
index af63fa99f665..28dd89d16cd2 100644
--- a/pkgs/by-name/qu/quick-webapps/package.nix
+++ b/pkgs/by-name/qu/quick-webapps/package.nix
@@ -65,7 +65,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/cosmic-utils/web-apps";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ pluiedev ];
+    maintainers = with lib.maintainers; [
+      pluiedev
+      HeitorAugustoLN
+    ];
     mainProgram = "dev.heppen.webapps";
   };
 })
