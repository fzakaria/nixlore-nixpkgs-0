From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mullvad-compass: 0.0.3 -> 0.0.4
Date: Wed, 17 Jun 2026 16:48:45 +0000
Message-ID: <532726.patch.8ccc564d1f8c@nixpkgs.nixlore.dev>
In-Reply-To: <532726@nixpkgs.nixlore.dev>
References: <532726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532726/commits/8ccc564d1f8ca3ee8690eef219c8100fea1da590
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a7c74c847c68ad1c28583e5e3d480094293174a4)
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
