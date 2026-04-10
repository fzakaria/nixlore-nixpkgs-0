From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libunibreak: 6.1 -> 7_0
Date: Fri, 10 Apr 2026 14:32:09 +0000
Message-ID: <508627.patch.52b2948ee895@nixpkgs.nixlore.dev>
In-Reply-To: <508627@nixpkgs.nixlore.dev>
References: <508627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508627/commits/52b2948ee895d54e6be0820004ecae4ba26ddcd9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libunibreak/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libunibreak/package.nix b/pkgs/by-name/li/libunibreak/package.nix
index 12c8795e30af..c9d6b2c63705 100644
--- a/pkgs/by-name/li/libunibreak/package.nix
+++ b/pkgs/by-name/li/libunibreak/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation rec {
   pname = "libunibreak";
-  version = "6.1";
+  version = "7_0";
 
   src =
     let
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
       owner = "adah1972";
       repo = "libunibreak";
       rev = "libunibreak_${rev_version}";
-      sha256 = "sha256-8yheb+XSvc1AqITjSutF+/4OWb4+7hweedKzhKJcE1Y=";
+      sha256 = "sha256-J+/L5pFudppf0l0Gk/6/Rwz5I59p9Aw11cUEPRPGP/8=";
     };
 
   nativeBuildInputs = [ autoreconfHook ];
