From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-ninja: 0.2.0.2-unstable-2026-04-18 -> 0-unstable-2026-04-29
Date: Tue, 05 May 2026 22:01:29 +0000
Message-ID: <517039.patch.0a0a1089d95a@nixpkgs.nixlore.dev>
In-Reply-To: <517039@nixpkgs.nixlore.dev>
References: <517039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517039/commits/0a0a1089d95a0a4ab62d0e2b760b8382f1505696
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdg-ninja/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xd/xdg-ninja/package.nix b/pkgs/by-name/xd/xdg-ninja/package.nix
index a0fe11636903..c877a926600d 100644
--- a/pkgs/by-name/xd/xdg-ninja/package.nix
+++ b/pkgs/by-name/xd/xdg-ninja/package.nix
@@ -10,13 +10,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "xdg-ninja";
-  version = "0.2.0.2-unstable-2026-04-18";
+  version = "0-unstable-2026-04-29";
 
   src = fetchFromGitHub {
     owner = "b3nj5m1n";
     repo = "xdg-ninja";
-    rev = "3cb5c53293838d624d29ae249fb3507703af4631";
-    hash = "sha256-iviya6odP0qEguvxcxni5wLGAFTWt8pnWmIEo1bNCbI=";
+    rev = "8d3c540111840b4765c7df5c79221508864c8366";
+    hash = "sha256-am8FF2C8BQOS0z6GT5MX2MIfSDNQX7vaeet2tLr05Sg=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
