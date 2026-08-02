From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libbass: add internet archive mention to update instructions
Date: Sun, 02 Aug 2026 00:59:31 +0000
Message-ID: <548284.patch.638035665b29@nixpkgs.nixlore.dev>
In-Reply-To: <548284@nixpkgs.nixlore.dev>
References: <548284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548284/commits/638035665b294954d0bf26292f0af80eee30e93d
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/audio/libbass/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/audio/libbass/default.nix b/pkgs/development/libraries/audio/libbass/default.nix
index a5291d643e80..008cbe9c1628 100644
--- a/pkgs/development/libraries/audio/libbass/default.nix
+++ b/pkgs/development/libraries/audio/libbass/default.nix
@@ -9,11 +9,11 @@
 
 # Upstream changes files in-place, to update:
 # 1. Check latest version at http://www.un4seen.com/
-# 2. Update `version`s and `hash` sums.
+# 2. Upload that URL to the internet archive (https://web.archive.org/save).
+# 3. Use the internet archive URL.
+# 4. Update `version`s and `hash` sums.
 # See also http://www.un4seen.com/forum/?topic=18614.0
 
-# Internet Archive used due to upstream URLs being unstable
-
 let
   allBass = {
     bass = {
