From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] jetbrains.jdk: fix homepage
Date: Wed, 25 Nov 2026 13:10:33 +0000
Message-ID: <593057.patch.957364db3158@nixpkgs.nixlore.dev>
In-Reply-To: <593057@nixpkgs.nixlore.dev>
References: <593057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593057/commits/957364db315803e0b30cd8c44b492d82f46c3d06
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7aba23611efc90512da162ed21ec742e61ebdd0a)
---
 pkgs/development/compilers/jetbrains-jdk/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/jetbrains-jdk/common.nix b/pkgs/development/compilers/jetbrains-jdk/common.nix
index 5e72b87b766a..f9453196934a 100644
--- a/pkgs/development/compilers/jetbrains-jdk/common.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/common.nix
@@ -232,7 +232,7 @@ jdk.overrideAttrs (oldAttrs: {
       JetBrains Runtime is not a certified build of OpenJDK. Please, use at
       your own risk.
     '';
-    homepage = "https://confluence.jetbrains.com/display/JBR/JetBrains+Runtime";
+    homepage = "https://github.com/JetBrains/JetBrainsRuntime";
     inherit (jdk.meta) license mainProgram;
     maintainers = with lib.maintainers; [
       aoli-al
