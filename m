From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s7: 11.7-unstable-2026-02-05 -> 11.7-unstable-2026-02-12
Date: Thu, 12 Feb 2026 20:42:36 +0000
Message-ID: <489914.patch.598b47b3701a@nixpkgs.nixlore.dev>
In-Reply-To: <489914@nixpkgs.nixlore.dev>
References: <489914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489914/commits/598b47b3701a77483fdbd261f1a491379aa314af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s7/s7/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/s7/s7/package.nix b/pkgs/by-name/s7/s7/package.nix
index fc93ba4eaf1d..55f18669f618 100644
--- a/pkgs/by-name/s7/s7/package.nix
+++ b/pkgs/by-name/s7/s7/package.nix
@@ -26,14 +26,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "s7";
-  version = "11.7-unstable-2026-02-05";
+  version = "11.7-unstable-2026-02-12";
 
   src = fetchFromGitLab {
     domain = "cm-gitlab.stanford.edu";
     owner = "bil";
     repo = "s7";
-    rev = "19e0128d82ac4d11d1ff0352d8c2dfd87e91effd";
-    hash = "sha256-CRp/Q9OngkGytuNGqgx2T/ASUSAbil+O9UZa0S+NwDA=";
+    rev = "7ce9e00589f550f9abc30c84e163c34ed1f511fe";
+    hash = "sha256-gcOFlW5usE7oBqFAmOCEVoXTQNCbMQ0jPR3roN5ZcPk=";
   };
 
   buildInputs =
