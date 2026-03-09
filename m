From: "FazalAAli" <fazal.ali.contact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] streamcontroller: 1.5.0-beta.12 -> 1.5.0-beta.13
Date: Mon, 09 Mar 2026 15:00:05 +0000
Message-ID: <498256.patch.f645e662ad05@nixpkgs.nixlore.dev>
In-Reply-To: <498256@nixpkgs.nixlore.dev>
References: <498256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498256/commits/f645e662ad05e99a9759189f17feb55e0230ed51
X-GitHub-Login: FazalAAli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/StreamController/StreamController/releases/tag/1.5.0-beta.13
---
 pkgs/by-name/st/streamcontroller/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/st/streamcontroller/package.nix b/pkgs/by-name/st/streamcontroller/package.nix
index fba6d917c05d..14a47105110d 100644
--- a/pkgs/by-name/st/streamcontroller/package.nix
+++ b/pkgs/by-name/st/streamcontroller/package.nix
@@ -18,19 +18,19 @@
 }:
 let
   # We have to hardcode revision because upstream often create multiple releases for the same version number.
-  # This is the commit hash that maps to 1.5.0-beta.12 released on 2025-10-11
-  rev = "73b7632ff2977d05763acd56e53bdc7a37d30c0c";
+  # This is the commit hash that maps to 1.5.0-beta.13 released on 2025-12-30
+  rev = "359de976eb23120d6e6a2d31104e15b37d1edfeb";
 in
 stdenv.mkDerivation {
   pname = "streamcontroller";
 
-  version = "1.5.0-beta.12";
+  version = "1.5.0-beta.13";
 
   src = fetchFromGitHub {
     repo = "StreamController";
     owner = "StreamController";
     inherit rev;
-    hash = "sha256-6H0FPkvjKSfso1+E0JwseOnubDXwYys0RVBbyaGCXw0=";
+    hash = "sha256-b5tRhXEQGRhaJd1Q/hlmqUTO+0F+3+lziYSi8QpUa9c=";
   };
 
   # The installation method documented upstream
