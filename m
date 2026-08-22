From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tellico: 4.2.1 -> 4.2.2
Date: Sat, 22 Aug 2026 12:39:36 +0000
Message-ID: <555382.patch.456f1b07977b@nixpkgs.nixlore.dev>
In-Reply-To: <555382@nixpkgs.nixlore.dev>
References: <555382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555382/commits/456f1b07977b03a2d2a58894bb8d8aa6100e6b87
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tellico/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/tellico/package.nix b/pkgs/by-name/te/tellico/package.nix
index b74e227721e1..7f086a002c17 100644
--- a/pkgs/by-name/te/tellico/package.nix
+++ b/pkgs/by-name/te/tellico/package.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tellico";
-  version = "4.2.1";
+  version = "4.2.2";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     owner = "office";
     repo = "tellico";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CVZ3iicTMjg/uRQj09aB+215gucs/gwJW89BcIlBeto=";
+    hash = "sha256-6V5eM6XU2P5GJRkW2oNtUcDZH+4Wlsz+bivrsqWOw4M=";
   };
 
   nativeBuildInputs = [
