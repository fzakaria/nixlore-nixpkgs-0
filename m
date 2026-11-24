From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ananicy-rules-cachyos: 0-unstable-2026-09-08 -> 0-unstable-2026-11-22
Date: Tue, 24 Nov 2026 08:30:32 +0000
Message-ID: <592481.patch.e7c2b1cbbb8a@nixpkgs.nixlore.dev>
In-Reply-To: <592481@nixpkgs.nixlore.dev>
References: <592481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592481/commits/e7c2b1cbbb8a26ccce753855562a37f5b1e28ccd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ananicy-rules-cachyos/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/ananicy-rules-cachyos/package.nix b/pkgs/by-name/an/ananicy-rules-cachyos/package.nix
index ba46007d1d4b..3a7086c85ba2 100644
--- a/pkgs/by-name/an/ananicy-rules-cachyos/package.nix
+++ b/pkgs/by-name/an/ananicy-rules-cachyos/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "ananicy-rules-cachyos";
-  version = "0-unstable-2026-09-08";
+  version = "0-unstable-2026-11-22";
 
   src = fetchFromGitHub {
     owner = "CachyOS";
     repo = "ananicy-rules";
-    rev = "03ef03fbf7e834385377432ccecaedd32e3414bb";
-    hash = "sha256-7aM+IsRctA/XIYVkqpljf4kHttoUtG9t/FO+Ium1XaM=";
+    rev = "a781d2c5d962c375ba189dec49f6e6633eaebc5a";
+    hash = "sha256-5Hl/yLXgc0Mk26K3zFkJFL6YQqP6n1Yn8Sz2ZmdS2sY=";
   };
 
   dontConfigure = true;
