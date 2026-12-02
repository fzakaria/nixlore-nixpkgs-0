From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] magento-cache-clean: 1.1.6 -> 1.2.0
Date: Wed, 02 Dec 2026 07:37:18 +0000
Message-ID: <596463.patch.574026a1505d@nixpkgs.nixlore.dev>
In-Reply-To: <596463@nixpkgs.nixlore.dev>
References: <596463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596463/commits/574026a1505ddfbb6c74a7af08de421c1e2e1e40
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit be362f83a1adb2fab219cbce1892d98cd0636ac2)
---
 pkgs/by-name/ma/magento-cache-clean/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/magento-cache-clean/package.nix b/pkgs/by-name/ma/magento-cache-clean/package.nix
index 9d5eaef91daf..fc3e21aecb49 100644
--- a/pkgs/by-name/ma/magento-cache-clean/package.nix
+++ b/pkgs/by-name/ma/magento-cache-clean/package.nix
@@ -10,13 +10,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "magento-cache-clean";
-  version = "1.1.6";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "mage-os";
     repo = "magento-cache-clean";
     tag = finalAttrs.version;
-    hash = "sha256-J1Tg6PyW/IdXv9B2YoAH1z93TJyaWpsMvca9+n8p6AQ=";
+    hash = "sha256-wTDt0CWP9Y6s5bJVJY5j1Ci+E8LmPjIknJCH7X3pBNE=";
   };
 
   strictDeps = true;
