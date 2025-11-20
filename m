From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/29] cosmic-launcher: fix passthru.updateScript
Date: Thu, 20 Nov 2025 09:38:23 +0000
Message-ID: <463426.patch.83820ef043a3@nixpkgs.nixlore.dev>
In-Reply-To: <463426@nixpkgs.nixlore.dev>
References: <463426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463426/commits/83820ef043a33f19eeffdd0a06c51178ae593564
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-launcher/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cosmic-launcher/package.nix b/pkgs/by-name/co/cosmic-launcher/package.nix
index 3f8764c05800..47bca4b67eec 100644
--- a/pkgs/by-name/co/cosmic-launcher/package.nix
+++ b/pkgs/by-name/co/cosmic-launcher/package.nix
@@ -51,7 +51,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         cosmic-autologin-noxwayland
         ;
     };
-    passthru.updateScript = nix-update-script {
+    updateScript = nix-update-script {
       extraArgs = [
         "--version"
         "unstable"
