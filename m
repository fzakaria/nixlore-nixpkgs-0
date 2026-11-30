From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] merge-ut-dictionaries: 0-unstable-2026-10-03 -> 0-unstable-2026-10-16
Date: Mon, 30 Nov 2026 04:38:31 +0000
Message-ID: <595376.patch.08f080ef4d2b@nixpkgs.nixlore.dev>
In-Reply-To: <595376@nixpkgs.nixlore.dev>
References: <595376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595376/commits/08f080ef4d2b1cc9455390c0b3b98db357dfb91a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/merge-ut-dictionaries/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/merge-ut-dictionaries/package.nix b/pkgs/by-name/me/merge-ut-dictionaries/package.nix
index 18faf36ac2d9..beeb48426c61 100644
--- a/pkgs/by-name/me/merge-ut-dictionaries/package.nix
+++ b/pkgs/by-name/me/merge-ut-dictionaries/package.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "merge-ut-dictionaries";
-  version = "0-unstable-2026-10-03";
+  version = "0-unstable-2026-10-16";
 
   src = fetchFromGitHub {
     owner = "utuhiro78";
     repo = "merge-ut-dictionaries";
-    rev = "6239884099ddc0c4d5bb1453b20441121d20593e";
-    hash = "sha256-w8cOhDho/ayFb0bG2cRCeFZknRi6YSI7qm2+n6mnPB0=";
+    rev = "640844881690e877d0e54dff024edb8ec7b77290";
+    hash = "sha256-8rtAInqEy8vY3jxqf/J0yA7Ox4YbSvd4WDIL/bzOoDs=";
   };
 
   patches = [
