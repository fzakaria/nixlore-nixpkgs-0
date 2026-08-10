From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains.rider: 2026.2.0.1 -> 2026.2.2
Date: Mon, 10 Aug 2026 12:37:01 +0000
Message-ID: <551129.patch.e356be7f5807@nixpkgs.nixlore.dev>
In-Reply-To: <551129@nixpkgs.nixlore.dev>
References: <551129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551129/commits/e356be7f580734c6c04b131281e7df8df1b3bb75
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/ides/rider.nix             | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/ides/rider.nix b/pkgs/applications/editors/jetbrains/ides/rider.nix
index fcce88fa0ad9..03cf9025591f 100644
--- a/pkgs/applications/editors/jetbrains/ides/rider.nix
+++ b/pkgs/applications/editors/jetbrains/ides/rider.nix
@@ -25,16 +25,16 @@ let
   # update-script-start: urls
   urls = {
     x86_64-linux = {
-      url = "https://download.jetbrains.com/rider/JetBrains.Rider-2026.2.0.1.tar.gz";
-      hash = "sha256-fpc9aJufO2Qiw7dyr1uOsMHsvBruFuX4D0KY1erpmwo=";
+      url = "https://download.jetbrains.com/rider/JetBrains.Rider-2026.2.2.tar.gz";
+      hash = "sha256-M7XEaoUKGa88RXNmNClew3rBBPzMg1bSFd+5Q5i9AhE=";
     };
     aarch64-linux = {
-      url = "https://download.jetbrains.com/rider/JetBrains.Rider-2026.2.0.1-aarch64.tar.gz";
-      hash = "sha256-MuK1dvi3fnPdSyETPeEkW4k7hNFPkHYtaKjp/IZzdIU=";
+      url = "https://download.jetbrains.com/rider/JetBrains.Rider-2026.2.2-aarch64.tar.gz";
+      hash = "sha256-+F5BuvlXGhaAbFlrmbRAEre5xN9c7XdBG8iB8oyhj+k=";
     };
     aarch64-darwin = {
-      url = "https://download.jetbrains.com/rider/JetBrains.Rider-2026.2.0.1-aarch64.dmg";
-      hash = "sha256-q0UXuh2RuH0sC1kqbjv0QcxmLtml9v3qeLRVcjCCVuw=";
+      url = "https://download.jetbrains.com/rider/JetBrains.Rider-2026.2.2-aarch64.dmg";
+      hash = "sha256-6ZECbVKeMcFuFjOJa4+Wk38o73hzKiKh+ar63dSN5hU=";
     };
   };
   # update-script-end: urls
@@ -48,8 +48,8 @@ in
   product = "Rider";
 
   # update-script-start: version
-  version = "2026.2.0.1";
-  buildNumber = "262.8665.385";
+  version = "2026.2.2";
+  buildNumber = "262.10315.191";
   # update-script-end: version
 
   src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
