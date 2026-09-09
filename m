From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kloak: 0.9.0-1 -> 0.9.1-1
Date: Wed, 09 Sep 2026 01:39:13 +0000
Message-ID: <561477.patch.3e58b7add47c@nixpkgs.nixlore.dev>
In-Reply-To: <561477@nixpkgs.nixlore.dev>
References: <561477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561477/commits/3e58b7add47c9239faead23a4f9976666a382158
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kl/kloak/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kl/kloak/package.nix b/pkgs/by-name/kl/kloak/package.nix
index 348550dcf988..9357eec531e7 100644
--- a/pkgs/by-name/kl/kloak/package.nix
+++ b/pkgs/by-name/kl/kloak/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kloak";
-  version = "0.9.0-1";
+  version = "0.9.1-1";
 
   src = fetchFromGitHub {
     owner = "Whonix";
     repo = "kloak";
     tag = finalAttrs.version;
-    hash = "sha256-nDeTxfb+dqLgF6ToKvo+8wTVkP4AVbaA9qhINJtEbas=";
+    hash = "sha256-/Aq5I2Q6YumtQ5neuH/4+jtvsgHStLLdfm7+b++Rsao=";
   };
 
   strictDeps = true;
