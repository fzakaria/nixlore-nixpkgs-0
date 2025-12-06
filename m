From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nextcloud-talk-desktop: fix Darwin hash
Date: Sat, 06 Dec 2025 19:07:20 +0000
Message-ID: <468499.patch.39fbb7488312@nixpkgs.nixlore.dev>
In-Reply-To: <468499@nixpkgs.nixlore.dev>
References: <468499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468499/commits/39fbb7488312e084bf8dcfe86ce74ba351c5d22d
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d3045f5740690cca34d7a16e49a446f9f0412cc7)
---
 pkgs/by-name/ne/nextcloud-talk-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
index 2814cfea4287..410f2ed33554 100644
--- a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
+++ b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
@@ -30,7 +30,7 @@ let
 
   hashes = {
     linux = "sha256-Nky3ws1UV0F4qjbBog53BjXkZ/ttTER/32NlB2ONJaE=";
-    darwin = "sha256-FgiUb2MNEqmbK4BphHQ7M2IeN7Vg1NQ9FR9UO4AfvNs=";
+    darwin = "sha256-N/v1842rheqrjG4pAwrSDYNWhQDgWinTiZPusD1dvaM=";
   };
 
   # Only x86_64-linux is supported with Darwin support being universal
