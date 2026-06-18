From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] wireplumber: 0.5.14 -> 0.5.15
Date: Thu, 18 Jun 2026 08:19:45 +0000
Message-ID: <532922.patch.5920f555679a@nixpkgs.nixlore.dev>
In-Reply-To: <532922@nixpkgs.nixlore.dev>
References: <532922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532922/commits/5920f555679a3c64005793ff1c2b16a10c935af4
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.freedesktop.org/pipewire/wireplumber/-/compare/0.5.14...0.5.15
---
 pkgs/by-name/wi/wireplumber/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/wireplumber/package.nix b/pkgs/by-name/wi/wireplumber/package.nix
index 3eadcd1f53fc..3cf1eb7c3881 100644
--- a/pkgs/by-name/wi/wireplumber/package.nix
+++ b/pkgs/by-name/wi/wireplumber/package.nix
@@ -25,7 +25,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wireplumber";
-  version = "0.5.14";
+  version = "0.5.15";
 
   outputs = [
     "out"
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "pipewire";
     repo = "wireplumber";
     tag = finalAttrs.version;
-    hash = "sha256-Ap7vrkSxVQFzAJoBN8wWer4gOFc8iknN1A9KyRfdImc=";
+    hash = "sha256-28JrX8V23VpTe6GPI6g/JlN7412yJLMcwEre2Jv77qg=";
   };
 
   strictDeps = true;
