From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] candy-icons: 0-unstable-2026-03-06 -> 0-unstable-2026-10-19
Date: Fri, 23 Oct 2026 21:01:54 +0000
Message-ID: <578053.patch.5060f8d9200c@nixpkgs.nixlore.dev>
In-Reply-To: <578053@nixpkgs.nixlore.dev>
References: <578053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578053/commits/5060f8d9200c722830a9d67cc72cab82127ce63a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/candy-icons/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/candy-icons/package.nix b/pkgs/by-name/ca/candy-icons/package.nix
index 6b35620f5558..75fc39aaf51e 100644
--- a/pkgs/by-name/ca/candy-icons/package.nix
+++ b/pkgs/by-name/ca/candy-icons/package.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "candy-icons";
-  version = "0-unstable-2026-03-06";
+  version = "0-unstable-2026-10-19";
 
   src = fetchFromGitHub {
     owner = "EliverLara";
     repo = "candy-icons";
-    rev = "83512fbcadcb7e1015ebbe1729a1894946b021be";
-    hash = "sha256-TzovzmfrUuaSrtpKCQxyXcih7cKSBhBtMpZLVwY/ScA=";
+    rev = "8d21022f3b77d6a3b44f9a4a1ed26d6a974c41f6";
+    hash = "sha256-OIVYHhSZV965eJ4mmCqzW4X8/t7aGDVjXRP1Y/wP6ms=";
   };
 
   nativeBuildInputs = [ gtk3 ];
