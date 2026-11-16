From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mympd: 26.1.2 -> 26.1.3
Date: Mon, 16 Nov 2026 09:46:14 +0000
Message-ID: <588942.patch.2f271786ca79@nixpkgs.nixlore.dev>
In-Reply-To: <588942@nixpkgs.nixlore.dev>
References: <588942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588942/commits/2f271786ca79aeb47b84d44f952b920a59346262
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/mympd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/my/mympd/package.nix b/pkgs/by-name/my/mympd/package.nix
index 86f0701eea53..7a6907553711 100644
--- a/pkgs/by-name/my/mympd/package.nix
+++ b/pkgs/by-name/my/mympd/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mympd";
-  version = "26.1.2";
+  version = "26.1.3";
 
   src = fetchFromGitHub {
     owner = "jcorporation";
     repo = "myMPD";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-S6g5XH5BpuAC8o1szMBnaTLNklmPB9pwbFkO3Ww68L4=";
+    sha256 = "sha256-7N7VHF4nFHhUiuGvKI43gxSbFT6hDG2NQFoUd75+CYI=";
   };
 
   nativeBuildInputs = [
