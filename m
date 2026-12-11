From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nextcloud33: 33.0.11 -> 33.0.12
Date: Fri, 11 Dec 2026 08:07:57 +0000
Message-ID: <600673.patch.5b5d65718d7b@nixpkgs.nixlore.dev>
In-Reply-To: <600673@nixpkgs.nixlore.dev>
References: <600673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600673/commits/5b5d65718d7b33f1625e20b3c7935c508c7c7d17
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2ea72aeb008986f74f5f5100a1a79144fc9e764c)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index b48df20e9e02..b15d54e00e67 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -65,8 +65,8 @@ in
   };
 
   nextcloud33 = generic {
-    version = "33.0.11";
-    hash = "sha256-MmDtP7wtJV/1tBZCfBUyBlHrfrwfpsBg6RbtkHUiEgU=";
+    version = "33.0.12";
+    hash = "sha256-J+lk9NKw5wnLN3pl4KnuN14D+5Z1IhWlkxqmvDGLHlE=";
     packages = nextcloud33Packages;
   };
 
