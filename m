From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/21] jetbrains.jdk: fix homepage
Date: Sat, 26 Sep 2026 10:25:12 +0000
Message-ID: <567137.patch.7aba23611efc@nixpkgs.nixlore.dev>
In-Reply-To: <567137@nixpkgs.nixlore.dev>
References: <567137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567137/commits/7aba23611efc90512da162ed21ec742e61ebdd0a
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/jetbrains-jdk/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/jetbrains-jdk/common.nix b/pkgs/development/compilers/jetbrains-jdk/common.nix
index ec2e3b70cf5d..c9467895fafd 100644
--- a/pkgs/development/compilers/jetbrains-jdk/common.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/common.nix
@@ -222,7 +222,7 @@ jdk.overrideAttrs (oldAttrs: {
       JetBrains Runtime is not a certified build of OpenJDK. Please, use at
       your own risk.
     '';
-    homepage = "https://confluence.jetbrains.com/display/JBR/JetBrains+Runtime";
+    homepage = "https://github.com/JetBrains/JetBrainsRuntime";
     inherit (jdk.meta) license mainProgram;
     maintainers = with lib.maintainers; [
       aoli-al
