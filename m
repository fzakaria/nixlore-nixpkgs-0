From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] numcpp: 2.17.0 -> 2.18.0
Date: Sun, 22 Nov 2026 01:04:34 +0000
Message-ID: <591544.patch.068216b27fad@nixpkgs.nixlore.dev>
In-Reply-To: <591544@nixpkgs.nixlore.dev>
References: <591544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591544/commits/068216b27fadb6c150000b35b6b17a25dbc6a3f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/numcpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nu/numcpp/package.nix b/pkgs/by-name/nu/numcpp/package.nix
index fd98841c08eb..74214235954a 100644
--- a/pkgs/by-name/nu/numcpp/package.nix
+++ b/pkgs/by-name/nu/numcpp/package.nix
@@ -9,13 +9,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "numcpp";
-  version = "2.17.0";
+  version = "2.18.0";
 
   src = fetchFromGitHub {
     owner = "dpilger26";
     repo = "NumCpp";
     tag = "Version_${finalAttrs.version}";
-    hash = "sha256-DkHfgO7KXB4wxyzwXSOOqDaCksMpytOSmCNXvTF3pjs=";
+    hash = "sha256-EpkTmp/jWtaNmFPtPNOf3VC8T/X2ifT95t8Ppg07hUk=";
   };
 
   patches = [ ./pytest-CMakeLists.patch ];
