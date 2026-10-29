From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vgmtools: 0.1-unstable-2026-10-10 -> 0.1-unstable-2026-10-17
Date: Thu, 29 Oct 2026 20:57:13 +0000
Message-ID: <580674.patch.9fe0b6156a10@nixpkgs.nixlore.dev>
In-Reply-To: <580674@nixpkgs.nixlore.dev>
References: <580674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580674/commits/9fe0b6156a1051df1f02ef67a0645fded5465f36
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vg/vgmtools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vg/vgmtools/package.nix b/pkgs/by-name/vg/vgmtools/package.nix
index 289c993c9f5a..7a3b01970f07 100644
--- a/pkgs/by-name/vg/vgmtools/package.nix
+++ b/pkgs/by-name/vg/vgmtools/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "vgmtools";
-  version = "0.1-unstable-2026-10-10";
+  version = "0.1-unstable-2026-10-17";
 
   src = fetchFromGitHub {
     owner = "vgmrips";
     repo = "vgmtools";
-    rev = "107f65c97d6aad1f5a839d40b094ea261d7a1b26";
-    hash = "sha256-XkliIz+kosPvx/djZxvSxGudT8wid3WkvX7t6iy6G90=";
+    rev = "6440f0f945d257af30c6f87906fa2d83d2a9d8ab";
+    hash = "sha256-LXH9APvtQBs2rTHxY6Qdd22gGy/T5QuFlqY8+BnBBSg=";
   };
 
   nativeBuildInputs = [
