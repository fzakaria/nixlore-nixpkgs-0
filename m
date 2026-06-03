From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leo-editor: 6.8.8 -> 6.8.10
Date: Wed, 03 Jun 2026 14:29:22 +0000
Message-ID: <527587.patch.d2936c1f3e61@nixpkgs.nixlore.dev>
In-Reply-To: <527587@nixpkgs.nixlore.dev>
References: <527587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527587/commits/d2936c1f3e610aa606d6348a70280b2926d6a962
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/leo-editor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/le/leo-editor/package.nix b/pkgs/by-name/le/leo-editor/package.nix
index 3366319ee810..b9bbf50dd86f 100644
--- a/pkgs/by-name/le/leo-editor/package.nix
+++ b/pkgs/by-name/le/leo-editor/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "leo-editor";
-  version = "6.8.8";
+  version = "6.8.10";
 
   src = fetchFromGitHub {
     owner = "leo-editor";
     repo = "leo-editor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-A7eFYdmKd4E515xRI4fuLs8wuC9sZu1qd2qMZXs7Ko0=";
+    hash = "sha256-7CFZvKjuovcLSIYUs/uRi+MCWH1aDHGL2pIQwwp7vhk=";
   };
 
   dontBuild = true;
