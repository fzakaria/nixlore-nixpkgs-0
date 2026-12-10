From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nextcloud33: 33.0.11 -> 33.0.12
Date: Thu, 10 Dec 2026 15:59:59 +0000
Message-ID: <600394.patch.2ea72aeb0089@nixpkgs.nixlore.dev>
In-Reply-To: <600394@nixpkgs.nixlore.dev>
References: <600394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600394/commits/2ea72aeb008986f74f5f5100a1a79144fc9e764c
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 7f98d8ddf184..999236556b35 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -62,8 +62,8 @@ let
 in
 {
   nextcloud33 = generic {
-    version = "33.0.11";
-    hash = "sha256-MmDtP7wtJV/1tBZCfBUyBlHrfrwfpsBg6RbtkHUiEgU=";
+    version = "33.0.12";
+    hash = "sha256-J+lk9NKw5wnLN3pl4KnuN14D+5Z1IhWlkxqmvDGLHlE=";
     packages = nextcloud33Packages;
   };
 
