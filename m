From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nextcloud34: 34.0.4 -> 34.0.5
Date: Thu, 15 Oct 2026 21:05:44 +0000
Message-ID: <574606.patch.e6fc285b4739@nixpkgs.nixlore.dev>
In-Reply-To: <574606@nixpkgs.nixlore.dev>
References: <574606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574606/commits/e6fc285b4739ae1dc124156bc748ef683d5b8351
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b2437375ec7f6f91f1d952c438d6c81144e23d33)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index dd894998945d..a8c5722f604d 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -71,8 +71,8 @@ in
   };
 
   nextcloud34 = generic {
-    version = "34.0.4";
-    hash = "sha256-APIm5jZPluCRirBhVxWPZmAbjO3CWvd39e5aMFb0K4M=";
+    version = "34.0.5";
+    hash = "sha256-BOw93fRlyfLCqebuXzm4GDmdTz1YFVb0HQhyvutZsKk=";
     packages = nextcloud34Packages;
   };
 
