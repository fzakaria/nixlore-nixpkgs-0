From: "andre4ik3" <andre4ik3@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] captive-browser: update source to codeberg
Date: Sun, 23 Aug 2026 06:51:49 +0000
Message-ID: <555645.patch.cd87d51f6530@nixpkgs.nixlore.dev>
In-Reply-To: <555645@nixpkgs.nixlore.dev>
References: <555645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555645/commits/cd87d51f65305d26cf1ab80c83c3cfbbbf1a1621
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/captive-browser/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/captive-browser/package.nix b/pkgs/by-name/ca/captive-browser/package.nix
index 41244b73fb19..5ecf8753ced0 100644
--- a/pkgs/by-name/ca/captive-browser/package.nix
+++ b/pkgs/by-name/ca/captive-browser/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  fetchFromGitHub,
+  fetchFromCodeberg,
   buildGoModule,
 }:
 
@@ -8,8 +8,8 @@ buildGoModule (finalAttrs: {
   pname = "captive-browser";
   version = "0-unstable-2025-11-05";
 
-  src = fetchFromGitHub {
-    owner = "pacoorozco";
+  src = fetchFromCodeberg {
+    owner = "pakus";
     repo = "captive-browser";
     rev = "ca6f74e132ecf298c87936d4c946fd551aefbbf7";
     sha256 = "sha256-wojx28GFg9whfkNxUbOVDVNHp8M7SLsmRBTP/Jh8nLQ=";
