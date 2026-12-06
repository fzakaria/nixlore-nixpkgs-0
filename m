From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] throttled: 0.13 -> 0.14
Date: Sun, 06 Dec 2026 13:58:26 +0000
Message-ID: <598319.patch.3185849b7e1c@nixpkgs.nixlore.dev>
In-Reply-To: <598319@nixpkgs.nixlore.dev>
References: <598319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598319/commits/3185849b7e1c998ab3f49adc4c612b7b4ba1fd0e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/throttled/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/th/throttled/package.nix b/pkgs/by-name/th/throttled/package.nix
index 04e391a94d28..0928895ec611 100644
--- a/pkgs/by-name/th/throttled/package.nix
+++ b/pkgs/by-name/th/throttled/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "throttled";
-  version = "0.13";
+  version = "0.14";
 
   src = fetchFromGitHub {
     owner = "erpalma";
     repo = "throttled";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-k3Lp9FusGA+VPnRBM4ObhXNf6l7JDJaLyJPDeLla0r8=";
+    hash = "sha256-zeGmj9TyefMxsmpniMU/bqIzHKKhHz8QriVvo7D2pn8=";
   };
 
   nativeBuildInputs = [ python3Packages.wrapPython ];
