From: "Ian Mitchell" <mitchell.ian.2001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] sc3-plugins: 3.13.0 -> 3.14.0
Date: Wed, 03 Jun 2026 18:30:20 +0000
Message-ID: <527684.patch.2a72e808cd85@nixpkgs.nixlore.dev>
In-Reply-To: <527684@nixpkgs.nixlore.dev>
References: <527684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527684/commits/2a72e808cd854b429ed2b8ad4317dff217396d8f
X-GitHub-Login: pretentiousUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/supercollider/sc3-plugins/releases/tag/Version-3.14.0
---
 .../supercollider/plugins/sc3-plugins.nix     | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix b/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix
index b3d5df6ac587..5dd3e9695392 100644
--- a/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix
+++ b/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix
@@ -11,24 +11,24 @@
 
 stdenv.mkDerivation rec {
   pname = "sc3-plugins";
-  version = "3.13.0";
+  version = "3.14.0";
 
   src = fetchurl {
     url = "https://github.com/supercollider/sc3-plugins/releases/download/Version-${version}/sc3-plugins-${version}-Source.tar.bz2";
-    sha256 = "sha256-+N7rhh1ALipy21HUC0jEQ2kCYbWlOveJg9TPe6dnF6I=";
+    sha256 = "sha256-CW9JVVdgeITg2/0TLprw1V8WW4VhBmCN2Ns8XmiZKh0=";
   };
 
   patches = [
-    (fetchpatch2 {
-      url = "https://github.com/supercollider/sc3-plugins/commit/3dc56bf7fcc1f2261afc13f96da762b78bcbfa51.patch";
-      hash = "sha256-lvXvGunfmjt6i+XPog14IKdnH1Qk8vefxplSDkXXXHU=";
-    })
+    # (fetchpatch2 {
+    #   url = "https://github.com/supercollider/sc3-plugins/commit/3dc56bf7fcc1f2261afc13f96da762b78bcbfa51.patch";
+    #   hash = "sha256-lvXvGunfmjt6i+XPog14IKdnH1Qk8vefxplSDkXXXHU=";
+    # })
 
     # Fix build with GCC 15
-    (fetchpatch2 {
-      url = "https://github.com/supercollider/sc3-plugins/commit/deaa55a7204bedf65a2000a463ae87a481bf3eb8.patch";
-      hash = "sha256-d8+4ZmedAwVt/AlU/YKqQF+80shEa8DiPnvMwJtW/RM=";
-    })
+    # (fetchpatch2 {
+    #   url = "https://github.com/supercollider/sc3-plugins/commit/deaa55a7204bedf65a2000a463ae87a481bf3eb8.patch";
+    #   hash = "sha256-d8+4ZmedAwVt/AlU/YKqQF+80shEa8DiPnvMwJtW/RM=";
+    # })
   ];
 
   strictDeps = true;
