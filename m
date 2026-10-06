From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rider: 2026.2.0.1 -> 2026.2.3.1
Date: Tue, 06 Oct 2026 03:58:53 +0000
Message-ID: <570743.patch.36eec4db59f7@nixpkgs.nixlore.dev>
In-Reply-To: <570743@nixpkgs.nixlore.dev>
References: <570743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570743/commits/36eec4db59f728fe3e31a6a18123829f798f8e37
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rider/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ri/rider/package.nix b/pkgs/by-name/ri/rider/package.nix
index fcce88fa0ad9..b6f7c404bc9f 100644
--- a/pkgs/by-name/ri/rider/package.nix
+++ b/pkgs/by-name/ri/rider/package.nix
@@ -25,16 +25,16 @@ let
   # update-script-start: urls
   urls = {
     x86_64-linux = {
-      url = "https://download.jetbrains.com/rider/JetBrains.Rider-2026.2.0.1.tar.gz";
-      hash = "sha256-fpc9aJufO2Qiw7dyr1uOsMHsvBruFuX4D0KY1erpmwo=";
+      url = "https://download.jetbrains.com/rider/JetBrains.Rider-2026.2.3.1.tar.gz";
+      hash = "sha256-+ksJpffPS2Y1sJOtxzE5kXeKjcdPJWFKK4l2sE3uXU4=";
     };
     aarch64-linux = {
-      url = "https://download.jetbrains.com/rider/JetBrains.Rider-2026.2.0.1-aarch64.tar.gz";
-      hash = "sha256-MuK1dvi3fnPdSyETPeEkW4k7hNFPkHYtaKjp/IZzdIU=";
+      url = "https://download.jetbrains.com/rider/JetBrains.Rider-2026.2.3.1-aarch64.tar.gz";
+      hash = "sha256-gjnB58A1Kp+3ncv2j7lVDWSyFWBqY17YiYEpHZKZWmE=";
     };
     aarch64-darwin = {
-      url = "https://download.jetbrains.com/rider/JetBrains.Rider-2026.2.0.1-aarch64.dmg";
-      hash = "sha256-q0UXuh2RuH0sC1kqbjv0QcxmLtml9v3qeLRVcjCCVuw=";
+      url = "https://download.jetbrains.com/rider/JetBrains.Rider-2026.2.3.1-aarch64.dmg";
+      hash = "sha256-OaqSf1eblbdmlH+4yo+njUlfah1ZQqlPQQThuHPEUgk=";
     };
   };
   # update-script-end: urls
@@ -48,8 +48,8 @@ in
   product = "Rider";
 
   # update-script-start: version
-  version = "2026.2.0.1";
-  buildNumber = "262.8665.385";
+  version = "2026.2.3.1";
+  buildNumber = "262.10968.170";
   # update-script-end: version
 
   src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
