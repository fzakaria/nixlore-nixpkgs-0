From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moka-icon-theme: fix version, modernize
Date: Sat, 26 Sep 2026 23:35:37 +0000
Message-ID: <567279.patch.6985801c1723@nixpkgs.nixlore.dev>
In-Reply-To: <567279@nixpkgs.nixlore.dev>
References: <567279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567279/commits/6985801c17234c85a38c0989a51d11f485939053
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moka-icon-theme/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/moka-icon-theme/package.nix b/pkgs/by-name/mo/moka-icon-theme/package.nix
index 6ce987e42127..fe57299b97e0 100644
--- a/pkgs/by-name/mo/moka-icon-theme/package.nix
+++ b/pkgs/by-name/mo/moka-icon-theme/package.nix
@@ -13,13 +13,16 @@
 
 stdenvNoCC.mkDerivation {
   pname = "moka-icon-theme";
-  version = "unstable-2019-05-29";
+  version = "5.4.0-unstable-2019-05-30";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "snwh";
     repo = "moka-icon-theme";
     rev = "c0355ea31e5cfdb6b44d8108f602d66817546a09";
-    sha256 = "0m4kfarkl94wdhsds2q1l9x5hfa9l3117l8j6j7qm7sf7yzr90c8";
+    hash = "sha256-iIGUvz9On4qPNBLRE8KgSTlYeqIBC900bJwkOrNyk1Q=";
   };
 
   nativeBuildInputs = [
