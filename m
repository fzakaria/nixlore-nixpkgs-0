From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] wireplumber: 0.5.20 -> 0.5.21
Date: Thu, 10 Dec 2026 17:36:12 +0000
Message-ID: <600436.patch.64b2c169052c@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/64b2c169052cc86fdb9a3671025f8f71c9994c1c
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.freedesktop.org/pipewire/wireplumber/-/compare/0.5.20...0.5.21
---
 pkgs/by-name/wi/wireplumber/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/wireplumber/package.nix b/pkgs/by-name/wi/wireplumber/package.nix
index 2c9694c07b0f..081413aff505 100644
--- a/pkgs/by-name/wi/wireplumber/package.nix
+++ b/pkgs/by-name/wi/wireplumber/package.nix
@@ -25,7 +25,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wireplumber";
-  version = "0.5.20";
+  version = "0.5.21";
 
   outputs = [
     "out"
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "pipewire";
     repo = "wireplumber";
     tag = finalAttrs.version;
-    hash = "sha256-ICdZBD8d3EylMY+9iy1ApuSPspKguCTPzId2lou6Pi0=";
+    hash = "sha256-PhSQUk+SmN912q4hhYcXvLdCzZyXeudV1kKrCxepFUA=";
   };
 
   strictDeps = true;
