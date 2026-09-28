From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opn2bankeditor: 1.3-unstable-2026-07-24 -> 1.3-unstable-2026-09-28
Date: Mon, 28 Sep 2026 14:56:03 +0000
Message-ID: <567901.patch.33d9291f746c@nixpkgs.nixlore.dev>
In-Reply-To: <567901@nixpkgs.nixlore.dev>
References: <567901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567901/commits/33d9291f746cf3d25ac6de7b23dbe4314c821412
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opn2bankeditor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opn2bankeditor/package.nix b/pkgs/by-name/op/opn2bankeditor/package.nix
index cd40162cad7e..a124a4e18867 100644
--- a/pkgs/by-name/op/opn2bankeditor/package.nix
+++ b/pkgs/by-name/op/opn2bankeditor/package.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opn2bankeditor";
-  version = "1.3-unstable-2026-07-24";
+  version = "1.3-unstable-2026-09-28";
 
   src = fetchFromGitHub {
     owner = "Wohlstand";
     repo = "opn2bankeditor";
-    rev = "4274c035c2b070c0c52da12dfe9cf241ac00aa4d";
+    rev = "7775c5ff686d6bbd1e54fbb10c2128aa22404c27";
     fetchSubmodules = true;
-    hash = "sha256-Or4iLI+JTyw0xbVla5uTbqhnU6PZuCaApYWma4pzBJQ=";
+    hash = "sha256-I+WgNvyFLJgHCdTDAzaW/7M6BRb/plhhrlpGA41a06E=";
   };
 
   nativeBuildInputs = [
