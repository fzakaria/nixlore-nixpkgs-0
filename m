From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blesh: 0.4.0-devel3-unstable-2026-08-19 -> 0.4.0-devel3-unstable-2026-09-05
Date: Sat, 05 Sep 2026 17:08:50 +0000
Message-ID: <560262.patch.853b1d6d45a9@nixpkgs.nixlore.dev>
In-Reply-To: <560262@nixpkgs.nixlore.dev>
References: <560262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560262/commits/853b1d6d45a99f8b13aabfbe1a9f15cf21fef03e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blesh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bl/blesh/package.nix b/pkgs/by-name/bl/blesh/package.nix
index 2e79406b1a75..43b947779278 100644
--- a/pkgs/by-name/bl/blesh/package.nix
+++ b/pkgs/by-name/bl/blesh/package.nix
@@ -10,14 +10,14 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "blesh";
-  version = "0.4.0-devel3-unstable-2026-08-19";
+  version = "0.4.0-devel3-unstable-2026-09-05";
 
   src = fetchFromGitHub {
     owner = "akinomyoga";
     repo = "ble.sh";
-    rev = "63c23e99f1f7133ae57b79f87b16d1f68cd39884";
+    rev = "69ee0587208881d18adc8a63028f714ab81ad94f";
     fetchSubmodules = true;
-    hash = "sha256-zE9ejja5uPrU0fCIofid29EeW9YAyEuTJ5Lja/PiLQY=";
+    hash = "sha256-Hmh/gBPtJEAuUq5K5EYK+QrH4gTr+Y1MNsVmS/IraRY=";
   };
 
   nativeBuildInputs = [
