From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] pipewire: 1.6.0 -> 1.6.1
Date: Sat, 07 Mar 2026 09:01:02 +0000
Message-ID: <497493.patch.4c11baf0b45b@nixpkgs.nixlore.dev>
In-Reply-To: <497493@nixpkgs.nixlore.dev>
References: <497493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497493/commits/4c11baf0b45be10597e2afc1b446e1de1ff083aa
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.freedesktop.org/pipewire/pipewire/-/compare/1.6.0...1.6.1

Changelog: https://gitlab.freedesktop.org/pipewire/pipewire/-/releases/1.6.1
---
 pkgs/by-name/pi/pipewire/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pipewire/package.nix b/pkgs/by-name/pi/pipewire/package.nix
index dbb5a24cfe34..97e7578a2581 100644
--- a/pkgs/by-name/pi/pipewire/package.nix
+++ b/pkgs/by-name/pi/pipewire/package.nix
@@ -88,7 +88,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pipewire";
-  version = "1.6.0";
+  version = "1.6.1";
 
   outputs = [
     "out"
@@ -104,7 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "pipewire";
     repo = "pipewire";
     tag = finalAttrs.version;
-    hash = "sha256-Xc5ouBvT8v0hA3lPfCjhCicoem0jk4knevj7LJJipJ4=";
+    hash = "sha256-xvdeswj58w54ZR7LDhVHe01o30U+zeK5ODb1HYI5iUQ=";
   };
 
   patches = [
