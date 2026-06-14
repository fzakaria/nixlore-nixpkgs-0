From: "Fabio Batista" <fabio@atelie.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jetbrains-toolbox: add maintainer fabiob
Date: Sun, 14 Jun 2026 03:28:01 +0000
Message-ID: <531548.patch.0d15f719785f@nixpkgs.nixlore.dev>
In-Reply-To: <531548@nixpkgs.nixlore.dev>
References: <531548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531548/commits/0d15f719785fe2a74c54efaded83d6037c6b4317
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e15c9e3344c53c3b6a4b9d132f6d8e200f5c3321)
---
 pkgs/by-name/je/jetbrains-toolbox/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/je/jetbrains-toolbox/package.nix b/pkgs/by-name/je/jetbrains-toolbox/package.nix
index e883a994d56c..171ec283590d 100644
--- a/pkgs/by-name/je/jetbrains-toolbox/package.nix
+++ b/pkgs/by-name/je/jetbrains-toolbox/package.nix
@@ -19,7 +19,10 @@ let
     homepage = "https://www.jetbrains.com/toolbox-app";
     license = lib.licenses.unfree;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    maintainers = with lib.maintainers; [ ners ];
+    maintainers = with lib.maintainers; [
+      ners
+      fabiob
+    ];
     platforms = [
       "aarch64-linux"
       "aarch64-darwin"
