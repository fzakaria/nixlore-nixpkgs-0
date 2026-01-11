From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xf86-video-geode: 2.18.1 -> 2.18.2
Date: Sun, 11 Jan 2026 00:49:12 +0000
Message-ID: <478886.patch.f646a49efa47@nixpkgs.nixlore.dev>
In-Reply-To: <478886@nixpkgs.nixlore.dev>
References: <478886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478886/commits/f646a49efa477fc2dd76f1ca638e0d670bed6706
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xf86-video-geode/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xf86-video-geode/package.nix b/pkgs/by-name/xf/xf86-video-geode/package.nix
index dba6eaf99ee3..12e7a188392b 100644
--- a/pkgs/by-name/xf/xf86-video-geode/package.nix
+++ b/pkgs/by-name/xf/xf86-video-geode/package.nix
@@ -12,7 +12,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xf86-video-geode";
-  version = "2.18.1";
+  version = "2.18.2";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "driver";
     repo = "xf86-video-geode";
     tag = "xf86-video-geode-${finalAttrs.version}";
-    hash = "sha256-y9fQpMg6qKjaQvDfqYbWscFomtzmHQ1cvzMaa4anhOE=";
+    hash = "sha256-G0w6Ft172ar5dwR3NAu+8vuvJqWKaknmpbdThpPR+kY=";
   };
 
   strictDeps = true;
