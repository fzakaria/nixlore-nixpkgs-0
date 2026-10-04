From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] musescore-evolution: 3.7.0-unstable-2026-09-22 -> 3.7.0-unstable-2026-10-02
Date: Sun, 04 Oct 2026 16:33:45 +0000
Message-ID: <570216.patch.591749cb7dff@nixpkgs.nixlore.dev>
In-Reply-To: <570216@nixpkgs.nixlore.dev>
References: <570216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570216/commits/591749cb7dff5f9fa28e2838c051348c544837c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/musescore-evolution/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/musescore-evolution/package.nix b/pkgs/by-name/mu/musescore-evolution/package.nix
index 22778b6ba0f1..65bf35979868 100644
--- a/pkgs/by-name/mu/musescore-evolution/package.nix
+++ b/pkgs/by-name/mu/musescore-evolution/package.nix
@@ -28,13 +28,13 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "musescore-evolution";
-  version = "3.7.0-unstable-2026-09-22";
+  version = "3.7.0-unstable-2026-10-02";
 
   src = fetchFromGitHub {
     owner = "Jojo-Schmitz";
     repo = "MuseScore";
-    rev = "29e066cd0955aed437239f17cbb6e46317dc73ee";
-    hash = "sha256-gf5AK3JK2SPRU7rse7ld3jX5T+yhUqXVg8/ZS03iFkM=";
+    rev = "f2a80b9f59dd396698b3b507a19a56bfb8791af2";
+    hash = "sha256-RD+XNTp1O8OfHk4utkPHs1AlsM7Vux1rtt7XzWfZ8K4=";
   };
 
   patches = [
