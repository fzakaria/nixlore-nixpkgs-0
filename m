From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mixxx: 2.5.3 -> 2.5.4
Date: Mon, 15 Dec 2025 02:11:16 +0000
Message-ID: <470900.patch.aeef90172734@nixpkgs.nixlore.dev>
In-Reply-To: <470900@nixpkgs.nixlore.dev>
References: <470900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470900/commits/aeef901727342bf84dd0159078d5e4a9ff56e0df
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mixxx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mixxx/package.nix b/pkgs/by-name/mi/mixxx/package.nix
index ee9cbed563a7..0eb52e3fb809 100644
--- a/pkgs/by-name/mi/mixxx/package.nix
+++ b/pkgs/by-name/mi/mixxx/package.nix
@@ -51,13 +51,13 @@
 
 stdenv.mkDerivation rec {
   pname = "mixxx";
-  version = "2.5.3";
+  version = "2.5.4";
 
   src = fetchFromGitHub {
     owner = "mixxxdj";
     repo = "mixxx";
     rev = version;
-    hash = "sha256-WmYoblIVygLnjNaFnRoEHmfnQcaBtIVOBZicEwD4NMw=";
+    hash = "sha256-D/+ys7VE2/xHUiDG80/voc1BFxwp9M0V89gPWy57XA0=";
   };
 
   # Should be removed when bumping to 2.6.x
