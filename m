From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] zenoh-plugin-webserver: 1.10.1 -> 1.10.2
Date: Wed, 28 Oct 2026 23:14:34 +0000
Message-ID: <580286.patch.678c8b42ea10@nixpkgs.nixlore.dev>
In-Reply-To: <580286@nixpkgs.nixlore.dev>
References: <580286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580286/commits/678c8b42ea10f42854181280a4b18336cdebe20a
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zenoh-plugin-webserver/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zenoh-plugin-webserver/package.nix b/pkgs/by-name/ze/zenoh-plugin-webserver/package.nix
index 9d90cf4e4ffb..a7347efde8e7 100644
--- a/pkgs/by-name/ze/zenoh-plugin-webserver/package.nix
+++ b/pkgs/by-name/ze/zenoh-plugin-webserver/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zenoh-plugin-webserver";
-  version = "1.10.1"; # nixpkgs-update: no auto update
+  version = "1.10.2"; # nixpkgs-update: no auto update
 
   src = fetchFromGitHub {
     owner = "eclipse-zenoh";
     repo = "zenoh-plugin-webserver";
     tag = finalAttrs.version;
-    hash = "sha256-1YMLy1kpEgF3zPbyekK12OMXOH/MI51dGNYE2QNK48U=";
+    hash = "sha256-jML032Pxr7B6MPK1+vKT5baBduL8c2SqjgzKaBcEALM=";
   };
 
-  cargoHash = "sha256-LhX9Dpnma67fHNg1dBNhmmUBjftv8vT2kKeFSL6WebU=";
+  cargoHash = "sha256-qwLiYWDBFm/VYfunOnGJFA1HQy1ZRWf375p8kRkHNzI=";
 
   meta = {
     description = "Implements an HTTP server mapping URLs to zenoh paths";
