From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] supermodel: 0-unstable-2025-04-17 -> 0-unstable-2026-03-01
Date: Tue, 05 May 2026 05:18:03 +0000
Message-ID: <516741.patch.9216418116c2@nixpkgs.nixlore.dev>
In-Reply-To: <516741@nixpkgs.nixlore.dev>
References: <516741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516741/commits/9216418116c20f7e6cc04ada2b157726883041a0
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/supermodel/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/supermodel/package.nix b/pkgs/by-name/su/supermodel/package.nix
index a28bb4e50d13..d3a748c31d78 100644
--- a/pkgs/by-name/su/supermodel/package.nix
+++ b/pkgs/by-name/su/supermodel/package.nix
@@ -11,12 +11,12 @@
 
 stdenv.mkDerivation {
   pname = "supermodel";
-  version = "0-unstable-2025-04-17";
+  version = "0-unstable-2026-03-01";
 
   src = fetchFromGitHub {
     owner = "trzy";
     repo = "supermodel";
-    rev = "2272893a0511c0b3b50f6dda64addb7014717dd3";
+    rev = "d6dec3dcf0922459801907950d966e5767c674de";
     hash = "sha256-3FdLBGxmi4Xj7ao2nvjLleJSTXvKQrhUWvnQr8DK/RY=";
   };
 
