From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] ropr: fix version date
Date: Fri, 07 Aug 2026 01:26:28 +0000
Message-ID: <550063.patch.bd46ae2f820b@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/bd46ae2f820b8f594611d13daf7f42629b46312e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Ben-Lichtman/ropr/commit/ec3eb2d91d9b4a940a8013a079ead47d7eab6dac was made at 2024-10-06
---
 pkgs/by-name/ro/ropr/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/ropr/package.nix b/pkgs/by-name/ro/ropr/package.nix
index 5fc76d4336ee..6afaa8227850 100644
--- a/pkgs/by-name/ro/ropr/package.nix
+++ b/pkgs/by-name/ro/ropr/package.nix
@@ -7,7 +7,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ropr";
-  version = "0.2.26-unstable-2025-07-20";
+  version = "0.2.26-unstable-2024-10-06";
 
   src = fetchFromGitHub {
     owner = "Ben-Lichtman";
