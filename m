From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] zenoh: 1.10.1 -> 1.10.2
Date: Wed, 28 Oct 2026 23:14:25 +0000
Message-ID: <580286.patch.087e51ab433d@nixpkgs.nixlore.dev>
In-Reply-To: <580286@nixpkgs.nixlore.dev>
References: <580286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580286/commits/087e51ab433d95ed08ae1eeeaccfbbe0d827146a
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zenoh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zenoh/package.nix b/pkgs/by-name/ze/zenoh/package.nix
index e0a2d8762425..293a6feb03f0 100644
--- a/pkgs/by-name/ze/zenoh/package.nix
+++ b/pkgs/by-name/ze/zenoh/package.nix
@@ -8,16 +8,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zenoh";
-  version = "1.10.1"; # nixpkgs-update: no auto update
+  version = "1.10.2"; # nixpkgs-update: no auto update
 
   src = fetchFromGitHub {
     owner = "eclipse-zenoh";
     repo = "zenoh";
     rev = finalAttrs.version;
-    hash = "sha256-RF/1xvJxx8D4LQWJOUZuxYvWRIpFdGS0BWJAhsiDXho=";
+    hash = "sha256-frD8Iye0lLbZBuol1d0hsiH6OQW4crjwimmy2dC0s8Q=";
   };
 
-  cargoHash = "sha256-cfOKHfunZa/mTj9CuGiJ6DCnp6C1Cu3Bre+HSkz1Qo4=";
+  cargoHash = "sha256-nnJtgS4eC3PWwHdVcZAYpZIYuBni0XQWXuSDuwA4ZBI=";
 
   cargoBuildFlags = [
     "--workspace"
