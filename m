From: "Connor Alecks" <git@econnah.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modprobed-db: 2.50 -> 2.51
Date: Sat, 29 Aug 2026 19:30:07 +0000
Message-ID: <557797.patch.623904488774@nixpkgs.nixlore.dev>
In-Reply-To: <557797@nixpkgs.nixlore.dev>
References: <557797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557797/commits/623904488774eae40a4758f74380017e40d5393c
X-GitHub-Login: notaclementine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/modprobed-db/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/modprobed-db/package.nix b/pkgs/by-name/mo/modprobed-db/package.nix
index 528349100e86..1eafb4405fd2 100644
--- a/pkgs/by-name/mo/modprobed-db/package.nix
+++ b/pkgs/by-name/mo/modprobed-db/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "modprobed-db";
-  version = "2.50";
+  version = "2.51";
 
   src = fetchFromGitHub {
     owner = "graysky2";
     repo = "modprobed-db";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-JcotyXFrxE9DmrGS8cx/+BvHeQ8rLd+0h4jIYD2NZmY=";
+    hash = "sha256-C73qDaY+I0bypaZqEipAuj4CAX1wIWhIMOzYpRiaGPE=";
   };
 
   strictDeps = true;
