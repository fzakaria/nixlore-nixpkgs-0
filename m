From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-hangul: 5.1.9 -> 5.1.10
Date: Sat, 20 Jun 2026 12:37:05 +0000
Message-ID: <533605.patch.0e9ec619eaae@nixpkgs.nixlore.dev>
In-Reply-To: <533605@nixpkgs.nixlore.dev>
References: <533605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533605/commits/0e9ec619eaae595d6ab319a420582d8ccb57ba6a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-hangul/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-hangul/package.nix b/pkgs/by-name/fc/fcitx5-hangul/package.nix
index 47dcd7b3e634..3e88529b78c0 100644
--- a/pkgs/by-name/fc/fcitx5-hangul/package.nix
+++ b/pkgs/by-name/fc/fcitx5-hangul/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation rec {
   pname = "fcitx5-hangul";
-  version = "5.1.9";
+  version = "5.1.10";
 
   src = fetchFromGitHub {
     owner = "fcitx";
     repo = pname;
     rev = version;
-    hash = "sha256-zxq/nINxLvhZCcndNyAUAOY74npFXcYUR78TlZVyRUk=";
+    hash = "sha256-ZeBTJ9SllLSVHt7kJOQL+q2SGjQkyYqD5SCXWj1QojE=";
   };
 
   nativeBuildInputs = [
