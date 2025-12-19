From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud-talk-desktop: 2.0.4 -> 2.0.5
Date: Fri, 19 Dec 2025 17:23:19 +0000
Message-ID: <472455.patch.77d4e8fb9a4c@nixpkgs.nixlore.dev>
In-Reply-To: <472455@nixpkgs.nixlore.dev>
References: <472455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472455/commits/77d4e8fb9a4c505f933f8477614c5c3f50d2916a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nextcloud-talk-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
index 410f2ed33554..10d30d052747 100644
--- a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
+++ b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
@@ -26,11 +26,11 @@
 }:
 let
   pname = "nextcloud-talk-desktop";
-  version = "2.0.4"; # Ensure both hashes (Linux and Darwin) are updated!
+  version = "2.0.5"; # Ensure both hashes (Linux and Darwin) are updated!
 
   hashes = {
-    linux = "sha256-Nky3ws1UV0F4qjbBog53BjXkZ/ttTER/32NlB2ONJaE=";
-    darwin = "sha256-N/v1842rheqrjG4pAwrSDYNWhQDgWinTiZPusD1dvaM=";
+    linux = "sha256-aKNrIbv6kaLoLmTZVgwncqzF4o/5C/hFXef3QqM7oBk=";
+    darwin = "sha256-Nli2z8eyAq5W3ALwHiH6+Ightk3Jf0gaWtwabOJS4gw=";
   };
 
   # Only x86_64-linux is supported with Darwin support being universal
