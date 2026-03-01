From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chatty: 0.8.8 -> 0.8.9
Date: Sun, 01 Mar 2026 04:10:01 +0000
Message-ID: <495419.patch.f2c87ce7b3df@nixpkgs.nixlore.dev>
In-Reply-To: <495419@nixpkgs.nixlore.dev>
References: <495419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495419/commits/f2c87ce7b3dfe4937b48bb33880b0e23029170af
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.gnome.org/World/Chatty/-/compare/v0.8.8...v0.8.9

Changelog: https://gitlab.gnome.org/World/Chatty/-/blob/v0.8.9/NEWS
---
 pkgs/by-name/ch/chatty/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/chatty/package.nix b/pkgs/by-name/ch/chatty/package.nix
index c142e52bb501..2b8c04700662 100644
--- a/pkgs/by-name/ch/chatty/package.nix
+++ b/pkgs/by-name/ch/chatty/package.nix
@@ -30,14 +30,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "chatty";
-  version = "0.8.8";
+  version = "0.8.9";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "World";
     repo = "Chatty";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pLdl44nLRFLH76499JcaKgXRpf51wqFm174gUa7noKc=";
+    hash = "sha256-XLpvgRSvIi3Wk5SaomROp94HDT8JNFfLdRX1PJgQYkI=";
   };
 
   nativeBuildInputs = [
