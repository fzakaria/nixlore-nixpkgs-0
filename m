From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcgiwrap: 1.1.0 -> 1.1.1
Date: Tue, 01 Dec 2026 00:36:01 +0000
Message-ID: <595881.patch.eb5ddef39f0d@nixpkgs.nixlore.dev>
In-Reply-To: <595881@nixpkgs.nixlore.dev>
References: <595881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595881/commits/eb5ddef39f0dd9ab1f72308b101dbb90bdc9c190
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcgiwrap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fc/fcgiwrap/package.nix b/pkgs/by-name/fc/fcgiwrap/package.nix
index e2be9fa2ae5a..66afa00acf02 100644
--- a/pkgs/by-name/fc/fcgiwrap/package.nix
+++ b/pkgs/by-name/fc/fcgiwrap/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fcgiwrap";
-  version = "1.1.0";
+  version = "1.1.1";
 
   src = fetchFromGitHub {
     owner = "gnosek";
     repo = "fcgiwrap";
     rev = finalAttrs.version;
-    hash = "sha256-znAsZk+aB2XO2NK8Mjc+DLwykYKHolnVQPErlaAx3Oc=";
+    hash = "sha256-KSM4WcYh8oo8UpEE2QsR1Mo2Z4L0ev//GGd2tsIMd9g=";
   };
 
   env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-fallthrough";
