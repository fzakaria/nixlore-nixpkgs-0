From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vgmtools: 0.1-unstable-2026-02-23 -> 0.1-unstable-2026-02-26
Date: Thu, 05 Mar 2026 04:58:50 +0000
Message-ID: <496785.patch.a91329ae4912@nixpkgs.nixlore.dev>
In-Reply-To: <496785@nixpkgs.nixlore.dev>
References: <496785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496785/commits/a91329ae49121c7d3be061e7388675bdf0525df0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vg/vgmtools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vg/vgmtools/package.nix b/pkgs/by-name/vg/vgmtools/package.nix
index 04fa27f45781..48b5621bdf27 100644
--- a/pkgs/by-name/vg/vgmtools/package.nix
+++ b/pkgs/by-name/vg/vgmtools/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "vgmtools";
-  version = "0.1-unstable-2026-02-23";
+  version = "0.1-unstable-2026-02-26";
 
   src = fetchFromGitHub {
     owner = "vgmrips";
     repo = "vgmtools";
-    rev = "728c8c75d770632244ac387307286344c2144cd3";
-    hash = "sha256-HIMOj9eWElHe/AozrM8prGNShV3gJEb8Zhd0irzELew=";
+    rev = "9962da3be999da57e0ea09e0deb1a479524e499f";
+    hash = "sha256-6P7i/BT+v26SvJtj/FH70XKwuTfp8PtSAChvHFY6aLw=";
   };
 
   nativeBuildInputs = [
