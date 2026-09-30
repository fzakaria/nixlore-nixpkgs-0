From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supercolliderPlugins.sc3-plugins: 3.14.0 -> 3.14.1
Date: Wed, 30 Sep 2026 10:21:22 +0000
Message-ID: <568568.patch.70a53351c5c0@nixpkgs.nixlore.dev>
In-Reply-To: <568568@nixpkgs.nixlore.dev>
References: <568568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568568/commits/70a53351c5c0ceafb7bed51424263876178c105b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/supercollider/plugins/sc3-plugins.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix b/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix
index 6377ada48dca..f7d64e60bdd6 100644
--- a/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix
+++ b/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation rec {
   pname = "sc3-plugins";
-  version = "3.14.0";
+  version = "3.14.1";
 
   src = fetchurl {
     url = "https://github.com/supercollider/sc3-plugins/releases/download/Version-${version}/sc3-plugins-${version}-Source.tar.bz2";
-    sha256 = "sha256-CW9JVVdgeITg2/0TLprw1V8WW4VhBmCN2Ns8XmiZKh0=";
+    sha256 = "sha256-Thaj0XjMLnKMYTiA3HK2Lk8xTcIOOhnR2oSUeY0SKvI=";
   };
 
   strictDeps = true;
