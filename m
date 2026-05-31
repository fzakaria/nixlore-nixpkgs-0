From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightspark: drop unused pcre dependency
Date: Sun, 31 May 2026 17:29:39 +0000
Message-ID: <526433.patch.f9ab7c3ac19b@nixpkgs.nixlore.dev>
In-Reply-To: <526433@nixpkgs.nixlore.dev>
References: <526433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526433/commits/f9ab7c3ac19b11c17d5740ea42ea9bcb53dd2778
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lightspark/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/lightspark/package.nix b/pkgs/by-name/li/lightspark/package.nix
index 470213675bea..62539355e3e7 100644
--- a/pkgs/by-name/li/lightspark/package.nix
+++ b/pkgs/by-name/li/lightspark/package.nix
@@ -8,7 +8,6 @@
   zlib,
   ffmpeg,
   glew,
-  pcre,
   rtmpdump,
   cairo,
   boost,
@@ -28,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "lightspark";
     repo = "lightspark";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-2+Kmwj2keCMR7UbKbY6UvrkX4CnW61elres8ltiZuUg=";
   };
 
@@ -46,7 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
     ffmpeg
     glew
-    pcre
     rtmpdump
     cairo
     boost
