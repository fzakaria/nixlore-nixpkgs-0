From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] replace: remove unnecessary CC definition
Date: Wed, 09 Dec 2026 20:18:43 +0000
Message-ID: <600007.patch.e9cb89f6c0d4@nixpkgs.nixlore.dev>
In-Reply-To: <600007@nixpkgs.nixlore.dev>
References: <600007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600007/commits/e9cb89f6c0d4c9662c22d6283c6ae2850cfc9547
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build seems to work just fine without it.
---
 pkgs/by-name/re/replace/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/re/replace/package.nix b/pkgs/by-name/re/replace/package.nix
index a7ec2e1be7db..5f53cf991113 100644
--- a/pkgs/by-name/re/replace/package.nix
+++ b/pkgs/by-name/re/replace/package.nix
@@ -17,7 +17,6 @@ stdenv.mkDerivation (finalAttrs: {
   makeFlags = [
     "TREE=$(out)"
     "MANTREE=$(TREE)/share/man"
-    "CC=${stdenv.cc.targetPrefix}cc"
   ];
 
   preBuild = ''
