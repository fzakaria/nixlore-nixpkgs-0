From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ldacbt: fix `pname`
Date: Sat, 04 Jul 2026 15:48:49 +0000
Message-ID: <538418.patch.b8aef9774fa3@nixpkgs.nixlore.dev>
In-Reply-To: <538418@nixpkgs.nixlore.dev>
References: <538418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538418/commits/b8aef9774fa389f6a2e6ead882c12efea4bf8e7f
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per the guidelines in `pkgs/README.md`.
---
 pkgs/by-name/ld/ldacbt/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ld/ldacbt/package.nix b/pkgs/by-name/ld/ldacbt/package.nix
index de766de0d615..007000dcbd24 100644
--- a/pkgs/by-name/ld/ldacbt/package.nix
+++ b/pkgs/by-name/ld/ldacbt/package.nix
@@ -5,7 +5,7 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  pname = "ldacBT";
+  pname = "ldacbt";
   version = "2.0.72";
 
   src = fetchFromGitHub {
