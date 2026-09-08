From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hidrd: fix version, modernize
Date: Tue, 08 Sep 2026 00:02:25 +0000
Message-ID: <561090.patch.b1cf0e08e6ab@nixpkgs.nixlore.dev>
In-Reply-To: <561090@nixpkgs.nixlore.dev>
References: <561090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561090/commits/b1cf0e08e6ab457b7f4d1982220eab4e1ff01adc
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hidrd/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/hidrd/package.nix b/pkgs/by-name/hi/hidrd/package.nix
index fe59be3d2be0..639a0effc025 100644
--- a/pkgs/by-name/hi/hidrd/package.nix
+++ b/pkgs/by-name/hi/hidrd/package.nix
@@ -7,13 +7,16 @@
 
 stdenv.mkDerivation {
   pname = "hidrd";
-  version = "unstable-2019-06-03";
+  version = "0.2.0-unstable-2019-06-03";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "DIGImend";
     repo = "hidrd";
     rev = "6c0ed39708a5777ac620f902f39c8a0e03eefe4e";
-    sha256 = "1rnhq6b0nrmphdig1qrpzpbpqlg3943gzpw0v7p5rwcdynb6bb94";
+    hash = "sha256-JK1llvWN8Vzu2YDf/wZJ41F81/034/Big7dmC5bB0OY=";
   };
 
   patches = [
