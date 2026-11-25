From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gvm-libs: 23.16.0 -> 23.17.0
Date: Wed, 25 Nov 2026 02:59:34 +0000
Message-ID: <592799.patch.3b126e75ae02@nixpkgs.nixlore.dev>
In-Reply-To: <592799@nixpkgs.nixlore.dev>
References: <592799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592799/commits/3b126e75ae02abb11b368b2622a16d4fea790e74
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gv/gvm-libs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gv/gvm-libs/package.nix b/pkgs/by-name/gv/gvm-libs/package.nix
index 679d8e947e86..1bfc605b6bf1 100644
--- a/pkgs/by-name/gv/gvm-libs/package.nix
+++ b/pkgs/by-name/gv/gvm-libs/package.nix
@@ -26,13 +26,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gvm-libs";
-  version = "23.16.0";
+  version = "23.17.0";
 
   src = fetchFromGitHub {
     owner = "greenbone";
     repo = "gvm-libs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uNYWzFuc3mNpy5lpGETVif+P5+PD56dUUAPKQSMA4Do=";
+    hash = "sha256-AA3hxonwTX5RkF9Cb7BKY0acvghdRitOB/hg+tDvFLE=";
   };
 
   postPatch = ''
