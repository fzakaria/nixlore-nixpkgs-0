From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vg: drop `whoami` dependency
Date: Wed, 19 Aug 2026 14:44:16 +0000
Message-ID: <554330.patch.1f0b5daa2390@nixpkgs.nixlore.dev>
In-Reply-To: <554330@nixpkgs.nixlore.dev>
References: <554330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554330/commits/1f0b5daa2390ed5a59188f2e4121223cbe4c8f93
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

was probably added by accident
---
 pkgs/by-name/vg/vg/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/vg/vg/package.nix b/pkgs/by-name/vg/vg/package.nix
index 781c8374e8b8..b0c38d6c3cd5 100644
--- a/pkgs/by-name/vg/vg/package.nix
+++ b/pkgs/by-name/vg/vg/package.nix
@@ -19,7 +19,6 @@
   python3,
   util-linux,
   which,
-  whoami,
 
   # run-time
   boost,
@@ -98,7 +97,6 @@ stdenv.mkDerivation (finalAttrs: {
     perl
     pkg-config
     which
-    whoami
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     util-linux # rev, and possibly others
