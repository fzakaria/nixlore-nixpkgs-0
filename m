From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] numcpp: 2.16.1 -> 2.17.0
Date: Thu, 24 Sep 2026 13:02:54 +0000
Message-ID: <566502.patch.47261ed47a0f@nixpkgs.nixlore.dev>
In-Reply-To: <566502@nixpkgs.nixlore.dev>
References: <566502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566502/commits/47261ed47a0fcb61aeb7dcee506770cbd6d1eaa3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/numcpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nu/numcpp/package.nix b/pkgs/by-name/nu/numcpp/package.nix
index c2384abefc9e..fd98841c08eb 100644
--- a/pkgs/by-name/nu/numcpp/package.nix
+++ b/pkgs/by-name/nu/numcpp/package.nix
@@ -9,13 +9,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "numcpp";
-  version = "2.16.1";
+  version = "2.17.0";
 
   src = fetchFromGitHub {
     owner = "dpilger26";
     repo = "NumCpp";
     tag = "Version_${finalAttrs.version}";
-    hash = "sha256-sCN2zXsBFm7jdcHweYJ3u0BE90FFwV5msHrSYc1dJfA=";
+    hash = "sha256-DkHfgO7KXB4wxyzwXSOOqDaCksMpytOSmCNXvTF3pjs=";
   };
 
   patches = [ ./pytest-CMakeLists.patch ];
