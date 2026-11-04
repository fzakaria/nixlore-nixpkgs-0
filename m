From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reflection: 0.4 -> 0.5
Date: Wed, 04 Nov 2026 20:33:42 +0000
Message-ID: <583314.patch.d12d65f8e868@nixpkgs.nixlore.dev>
In-Reply-To: <583314@nixpkgs.nixlore.dev>
References: <583314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583314/commits/d12d65f8e8683dd2690a74bff76d894295dcd277
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/p2panda/reflection/compare/0.4...0.5

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/re/reflection/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/reflection/package.nix b/pkgs/by-name/re/reflection/package.nix
index e282beb2bb07..20ff24376f27 100644
--- a/pkgs/by-name/re/reflection/package.nix
+++ b/pkgs/by-name/re/reflection/package.nix
@@ -26,18 +26,18 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "reflection";
-  version = "0.4";
+  version = "0.5";
 
   src = fetchFromGitHub {
     owner = "p2panda";
     repo = "reflection";
     tag = finalAttrs.version;
-    hash = "sha256-VPfYbMAyKv+2lWJ/TcQ7Em6kbutnJQIgbBTEqOnEDcc=";
+    hash = "sha256-ZkOTF9i3N49QhU3oLrJUEcRL/RhZ8tguPxsoGPFckfk=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-3RR/YfJsq0eaRhaVVnocV5R1fbQ6YKsQ3QVZ1dc5HsI=";
+    hash = "sha256-7ZWpeZ3r9ITcI/IQwPEeNvM9OWlJJGBLx9gZ1KvyWgY=";
   };
 
   env = {
