From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clipman: 1.6.4 -> 1.6.5
Date: Fri, 10 Oct 2025 15:33:16 +0000
Message-ID: <450712.patch.02cc03f2a174@nixpkgs.nixlore.dev>
In-Reply-To: <450712@nixpkgs.nixlore.dev>
References: <450712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450712/commits/02cc03f2a1743c09a780ce2587f35f3690c96b4f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clipman/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clipman/package.nix b/pkgs/by-name/cl/clipman/package.nix
index d3f75c80d72e..284c20fc5b82 100644
--- a/pkgs/by-name/cl/clipman/package.nix
+++ b/pkgs/by-name/cl/clipman/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule rec {
   pname = "clipman";
-  version = "1.6.4";
+  version = "1.6.5";
 
   src = fetchFromGitHub {
     owner = "chmouel";
     repo = "clipman";
     rev = "v${version}";
-    sha256 = "sha256-kuW74iUVLfIUWf3gaKM7IuMU1nfpU9SbSsfeZDbYGhY=";
+    sha256 = "sha256-fAiXivLXpxezvMUKv0HfDvzSN60G4RFfgi6/fO0C1p8=";
   };
 
-  vendorHash = "sha256-I1RWyjyOfppGi+Z5nvAei5zEvl0eQctcH8NP0MYSTbg=";
+  vendorHash = "sha256-QD/ucnIqPHgKaYRmBO4fwDVqC7kKlYmBaZp3XBWudy0=";
 
   outputs = [
     "out"
