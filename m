From: "Fionera" <fionera@fionera.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/fuzzel: remove fionera from maintainers list
Date: Tue, 08 Sep 2026 07:27:57 +0000
Message-ID: <561177.patch.3652ce3c1efb@nixpkgs.nixlore.dev>
In-Reply-To: <561177@nixpkgs.nixlore.dev>
References: <561177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561177/commits/3652ce3c1efbc06019ef0d415b9bb8a39546a5bf
X-GitHub-Login: fionera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/fuzzel/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/fu/fuzzel/package.nix b/pkgs/by-name/fu/fuzzel/package.nix
index 5daea3dd9a1c..f47751057761 100644
--- a/pkgs/by-name/fu/fuzzel/package.nix
+++ b/pkgs/by-name/fu/fuzzel/package.nix
@@ -80,7 +80,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     mainProgram = "fuzzel";
     maintainers = with lib.maintainers; [
-      fionera
       rodrgz
     ];
     platforms = with lib.platforms; linux;
