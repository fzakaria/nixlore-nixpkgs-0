From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-fonts: 0-unstable-2026-11-26 -> 0-unstable-2026-12-04
Date: Mon, 07 Dec 2026 02:43:04 +0000
Message-ID: <598564.patch.b6f1c42ec828@nixpkgs.nixlore.dev>
In-Reply-To: <598564@nixpkgs.nixlore.dev>
References: <598564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598564/commits/b6f1c42ec828a6977f76987b7f47c2f252f5db3d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-fonts/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/google-fonts/package.nix b/pkgs/by-name/go/google-fonts/package.nix
index 937024768294..da14677f7508 100644
--- a/pkgs/by-name/go/google-fonts/package.nix
+++ b/pkgs/by-name/go/google-fonts/package.nix
@@ -8,7 +8,7 @@
 
 stdenvNoCC.mkDerivation {
   pname = "google-fonts";
-  version = "0-unstable-2026-11-26";
+  version = "0-unstable-2026-12-04";
 
   # Adobe Blank is split out in a separate output,
   # because it causes crashes with `libfontconfig`.
@@ -21,8 +21,8 @@ stdenvNoCC.mkDerivation {
   src = fetchFromGitHub {
     owner = "google";
     repo = "fonts";
-    rev = "5026800714d07231937d92eb4cceabf06e05d74e";
-    hash = "sha256-fSyJ+yJOQbN+bW3sxWRtFACe7zv6nPUobrFof6KEoYo=";
+    rev = "4662aa00aa3cbe69de11428b65ead922c2ab9683";
+    hash = "sha256-9ZpbPDebe825gnaq42zIgZhLETO8oMx8urbKtw4nWPc=";
   };
 
   postPatch = ''
