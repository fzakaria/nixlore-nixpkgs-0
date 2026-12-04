From: "AiroPi" <47398145+AiroPi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whatsapp-for-mac: add airopi to maintainers
Date: Fri, 04 Dec 2026 08:56:24 +0000
Message-ID: <597421.patch.fc320f0b1615@nixpkgs.nixlore.dev>
In-Reply-To: <597421@nixpkgs.nixlore.dev>
References: <597421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597421/commits/fc320f0b1615518da189ec62e76f61f79968c0fb
X-GitHub-Login: AiroPi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix              | 7 +++++++
 pkgs/by-name/wh/whatsapp-for-mac/package.nix | 5 ++++-
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8ea20ae31b76..5e1f3aa5737b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1061,6 +1061,13 @@
     githubId = 21955960;
     email = "airone01@proton.me";
   };
+  airopi = {
+    email = "pi@airopi.dev";
+    github = "AiroPi";
+    githubId = 47398145;
+    matrix = "@pi:airopi.dev";
+    name = "airopi";
+  };
   airrnot = {
     name = "airRnot";
     github = "airRnot1106";
diff --git a/pkgs/by-name/wh/whatsapp-for-mac/package.nix b/pkgs/by-name/wh/whatsapp-for-mac/package.nix
index ae02fa961448..ed6d33a886ee 100644
--- a/pkgs/by-name/wh/whatsapp-for-mac/package.nix
+++ b/pkgs/by-name/wh/whatsapp-for-mac/package.nix
@@ -51,7 +51,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Native desktop client for WhatsApp";
     homepage = "https://www.whatsapp.com/";
     license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ iivusly ];
+    maintainers = with lib.maintainers; [
+      iivusly
+      airopi
+    ];
     platforms = lib.platforms.darwin;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
