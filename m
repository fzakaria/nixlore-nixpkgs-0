From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-desktop-portal: enable debug info
Date: Sun, 07 Dec 2025 21:04:41 +0000
Message-ID: <468786.patch.2a15c5b21f42@nixpkgs.nixlore.dev>
In-Reply-To: <468786@nixpkgs.nixlore.dev>
References: <468786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468786/commits/2a15c5b21f42431f67de893615b81db0ef571d11
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/xdg-desktop-portal/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/xdg-desktop-portal/default.nix b/pkgs/development/libraries/xdg-desktop-portal/default.nix
index e10756567ff0..915ad886485c 100644
--- a/pkgs/development/libraries/xdg-desktop-portal/default.nix
+++ b/pkgs/development/libraries/xdg-desktop-portal/default.nix
@@ -40,6 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     "out"
     "installedTests"
   ];
+  separateDebugInfo = true;
 
   src = fetchFromGitHub {
     owner = "flatpak";
