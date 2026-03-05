From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] nixos/nextcloud: add nextcloud33
Date: Thu, 05 Mar 2026 23:38:45 +0000
Message-ID: <497020.patch.ee62dc88592a@nixpkgs.nixlore.dev>
In-Reply-To: <497020@nixpkgs.nixlore.dev>
References: <497020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497020/commits/ee62dc88592af58217d55d49df7c5f4551f010de
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 1 +
 nixos/tests/nextcloud/default.nix             | 1 +
 2 files changed, 2 insertions(+)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index beb628c42214..5b4fd2dd5828 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -466,6 +466,7 @@ in
       relatedPackages = [
         "nextcloud31"
         "nextcloud32"
+        "nextcloud33"
       ];
     };
     phpPackage = lib.mkPackageOption pkgs "php" {
diff --git a/nixos/tests/nextcloud/default.nix b/nixos/tests/nextcloud/default.nix
index 72f7a28070b5..050aa4a30cef 100644
--- a/nixos/tests/nextcloud/default.nix
+++ b/nixos/tests/nextcloud/default.nix
@@ -144,5 +144,6 @@ listToAttrs (
   concatMap genTests [
     31
     32
+    33
   ]
 )
