From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modprobed-db: 2.51 -> 2.52
Date: Sun, 08 Nov 2026 13:49:02 +0000
Message-ID: <584952.patch.26bb3cb413cb@nixpkgs.nixlore.dev>
In-Reply-To: <584952@nixpkgs.nixlore.dev>
References: <584952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584952/commits/26bb3cb413cb6a10a312683025726322bc7a968e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/modprobed-db/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/modprobed-db/package.nix b/pkgs/by-name/mo/modprobed-db/package.nix
index 1eafb4405fd2..039c394c967b 100644
--- a/pkgs/by-name/mo/modprobed-db/package.nix
+++ b/pkgs/by-name/mo/modprobed-db/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "modprobed-db";
-  version = "2.51";
+  version = "2.52";
 
   src = fetchFromGitHub {
     owner = "graysky2";
     repo = "modprobed-db";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-C73qDaY+I0bypaZqEipAuj4CAX1wIWhIMOzYpRiaGPE=";
+    hash = "sha256-YmFpskEdr/7kg15Ptp7+VCWhccXMrzpOlHh8WjGUtnI=";
   };
 
   strictDeps = true;
