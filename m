From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gf: 0-unstable-2025-09-21 -> 0-unstable-2025-10-05
Date: Tue, 07 Oct 2025 13:15:03 +0000
Message-ID: <449501.patch.056c3e49754c@nixpkgs.nixlore.dev>
In-Reply-To: <449501@nixpkgs.nixlore.dev>
References: <449501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449501/commits/056c3e49754ceb16d0ff60982b347fce77ef8f1b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gf/gf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gf/gf/package.nix b/pkgs/by-name/gf/gf/package.nix
index 512738906806..74154e93ccc6 100644
--- a/pkgs/by-name/gf/gf/package.nix
+++ b/pkgs/by-name/gf/gf/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation {
   pname = "gf";
-  version = "0-unstable-2025-09-21";
+  version = "0-unstable-2025-10-05";
 
   src = fetchFromGitHub {
     repo = "gf";
     owner = "nakst";
-    rev = "5fc7f422c8344277601860646c6ff6e72c8e7041";
-    hash = "sha256-YdeF4pBKLn3r3xM7ppX30D196RmO/P8WDj0Zsh7Vdmc=";
+    rev = "1c988881798263c58ead08bb74b14b6861853c64";
+    hash = "sha256-EodC+kxfyNdW9r9DiX1SwiyOUbv1wBfiftMm7m4BFLI=";
   };
 
   nativeBuildInputs = [
