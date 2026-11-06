From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nerva: 1.84.0 -> 1.84.2
Date: Fri, 06 Nov 2026 10:08:01 +0000
Message-ID: <583960.patch.0acae37aeac5@nixpkgs.nixlore.dev>
In-Reply-To: <583960@nixpkgs.nixlore.dev>
References: <583960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583960/commits/0acae37aeac58cb7ffef4de6250666af541ab0ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nerva/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nerva/package.nix b/pkgs/by-name/ne/nerva/package.nix
index 4a6448838776..4adbdc5a75df 100644
--- a/pkgs/by-name/ne/nerva/package.nix
+++ b/pkgs/by-name/ne/nerva/package.nix
@@ -6,13 +6,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "nerva";
-  version = "1.84.0";
+  version = "1.84.2";
 
   src = fetchFromGitHub {
     owner = "praetorian-inc";
     repo = "nerva";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sW8xlH/UV/ssGFoiVHsH0ruUWgWN9S/EcSwOtM5z0Ms=";
+    hash = "sha256-cYay+ZwH2wmW4nQ/Dwf4pEHCpBcd7ALLKgN5DDPgQvg=";
   };
 
   vendorHash = "sha256-Fjxs+JKq9Lv9wBQEjvSlEw9cpgm/Ye1l4iqdjRa8+X8=";
