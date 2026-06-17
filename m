From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mullvad-compass: 0.0.3 -> 0.0.4
Date: Wed, 17 Jun 2026 14:00:44 +0000
Message-ID: <532681.patch.a7c74c847c68@nixpkgs.nixlore.dev>
In-Reply-To: <532681@nixpkgs.nixlore.dev>
References: <532681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532681/commits/a7c74c847c68ad1c28583e5e3d480094293174a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mullvad-compass/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/mullvad-compass/package.nix b/pkgs/by-name/mu/mullvad-compass/package.nix
index 6888e00ed773..f4bff4938257 100644
--- a/pkgs/by-name/mu/mullvad-compass/package.nix
+++ b/pkgs/by-name/mu/mullvad-compass/package.nix
@@ -6,13 +6,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "mullvad-compass";
-  version = "0.0.3";
+  version = "0.0.4";
 
   src = fetchFromGitHub {
     owner = "Ch00k";
     repo = "mullvad-compass";
     tag = finalAttrs.version;
-    hash = "sha256-OhaXabjkimeMXty6msqDJVvnWXu8G6jWz/E2x7ZYrDI=";
+    hash = "sha256-4Q6Pm20stbuY+KQHhIPGegCIwGiYIagduN//d+CKKXE=";
   };
 
   vendorHash = "sha256-gEdtoJjCa0nVyi7T4zzv6xUDTQCYFi4ANFaqXGeqcsI=";
