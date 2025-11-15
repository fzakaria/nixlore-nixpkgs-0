From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] swaylock-plugin: Add matthiasbeyer as maintainer
Date: Sat, 15 Nov 2025 19:04:42 +0000
Message-ID: <462013.patch.27b72768c3f5@nixpkgs.nixlore.dev>
In-Reply-To: <462013@nixpkgs.nixlore.dev>
References: <462013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462013/commits/27b72768c3f5f9db23363d38ad814c527293f53b
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/sw/swaylock-plugin/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sw/swaylock-plugin/package.nix b/pkgs/by-name/sw/swaylock-plugin/package.nix
index 7b063f231f3a..086402e40a45 100644
--- a/pkgs/by-name/sw/swaylock-plugin/package.nix
+++ b/pkgs/by-name/sw/swaylock-plugin/package.nix
@@ -83,6 +83,9 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "swaylock-plugin";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ picnoir ];
+    maintainers = with lib.maintainers; [
+      picnoir
+      matthiasbeyer
+    ];
   };
 })
