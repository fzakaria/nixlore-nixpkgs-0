From: "blackzeshi" <105582686+zeshi09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] caido: 0.49.0 -> 0.50.0
Date: Sat, 02 Aug 2025 00:11:42 +0000
Message-ID: <430248.patch.d5ff56670315@nixpkgs.nixlore.dev>
In-Reply-To: <430248@nixpkgs.nixlore.dev>
References: <430248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430248/commits/d5ff56670315777785cd31a78038dc4b89efc725
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d4dc77991f3ac30cb22a9337107f5f7f62ba0031)
---
 pkgs/by-name/ca/caido/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/caido/package.nix b/pkgs/by-name/ca/caido/package.nix
index 2ed7a1a07b8d..310c3913605f 100644
--- a/pkgs/by-name/ca/caido/package.nix
+++ b/pkgs/by-name/ca/caido/package.nix
@@ -15,14 +15,14 @@ let
     "cli"
     "desktop"
   ];
-  version = "0.49.0";
+  version = "0.50.0";
   cli = fetchurl {
     url = "https://caido.download/releases/v${version}/caido-cli-v${version}-linux-x86_64.tar.gz";
-    hash = "sha256-pPFTN/KjwZZXJvFHttw3dQr7AQnIIEkyxlsWEx61Kbc=";
+    hash = "sha256-Hb+Ul/DAK+ciay4N56r/lX4q43u0gWrJv5o03rmoqhk=";
   };
   desktop = fetchurl {
     url = "https://caido.download/releases/v${version}/caido-desktop-v${version}-linux-x86_64.AppImage";
-    hash = "sha256-bvK2SdFrIpX/cJghwW0QJ6wkTndRIZZ3qf7dHqeZTgY=";
+    hash = "sha256-GLEtAm2XQCYjgYeZpQUTd46sPbsxdDoanLBYNpHT1Do=";
   };
   appimageContents = appimageTools.extractType2 {
     inherit pname version;
