From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] jetbrains.jdk: fix homepage
Date: Sun, 20 Sep 2026 03:08:47 +0000
Message-ID: <565116.patch.dd25efc28074@nixpkgs.nixlore.dev>
In-Reply-To: <565116@nixpkgs.nixlore.dev>
References: <565116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565116/commits/dd25efc280742425d3fd22c65a2cbc33a5911a77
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
