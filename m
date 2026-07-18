From: "Samiser" <github@me.samiser.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] rizinPlugins.jsdec: 0.8.0 -> 0.9.0
Date: Sat, 18 Jul 2026 16:45:09 +0000
Message-ID: <543269.patch.85e3b3aa2ea3@nixpkgs.nixlore.dev>
In-Reply-To: <543269@nixpkgs.nixlore.dev>
References: <543269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543269/commits/85e3b3aa2ea3b3cadac38b551bf2f38ac37e80e7
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rizin/jsdec.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ri/rizin/jsdec.nix b/pkgs/by-name/ri/rizin/jsdec.nix
index 728d0b2a36a5..26ad136d2d2b 100644
--- a/pkgs/by-name/ri/rizin/jsdec.nix
+++ b/pkgs/by-name/ri/rizin/jsdec.nix
@@ -10,7 +10,7 @@
 }:
 
 let
-  version = "0.8.0";
+  version = "0.9.0";
 
   libquickjs = fetchFromGitHub {
     owner = "quickjs-ng";
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "rizinorg";
     repo = "jsdec";
     rev = "v${version}";
-    hash = "sha256-Xc8FMKSGdjrp288u49R6YC0xiynwHeoZe2P/UqnfsFU=";
+    hash = "sha256-9FNsFPQf3GyREXsagWDHctfne28lct6dPH8vKvF8kpY=";
   };
 
   postUnpack = ''
