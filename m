From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] litehtml: 0.9 -> 0.10
Date: Sun, 14 Jun 2026 01:55:45 +0000
Message-ID: <531527.patch.43f84db4dc9b@nixpkgs.nixlore.dev>
In-Reply-To: <531527@nixpkgs.nixlore.dev>
References: <531527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531527/commits/43f84db4dc9b246993b05b6ba774c2a1f79f47cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/litehtml/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/litehtml/package.nix b/pkgs/by-name/li/litehtml/package.nix
index b5db137ce7c4..ddf20008a075 100644
--- a/pkgs/by-name/li/litehtml/package.nix
+++ b/pkgs/by-name/li/litehtml/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "litehtml";
-  version = "0.9";
+  version = "0.10";
 
   src = fetchFromGitHub {
     owner = "litehtml";
     repo = "litehtml";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ZE/HKzo3ejKpW/ih3sJwn2hzCtsBhAXeJWGezYd6Yc4";
+    hash = "sha256-OPyluMC7dSVvS4/tFNzeogOT6elA7paW3duTR+8/VuE=";
   };
 
   # Don't search for non-existent gumbo cmake config
