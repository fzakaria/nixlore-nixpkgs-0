From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitritter: 2026-10 -> 2026-10-pre
Date: Wed, 21 Oct 2026 00:53:08 +0000
Message-ID: <576616.patch.a4bfaffcc61e@nixpkgs.nixlore.dev>
In-Reply-To: <576616@nixpkgs.nixlore.dev>
References: <576616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576616/commits/a4bfaffcc61e56de895a00df86a6e07486a9f64c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitritter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bi/bitritter/package.nix b/pkgs/by-name/bi/bitritter/package.nix
index b76b4806f4a1..6e1254c56738 100644
--- a/pkgs/by-name/bi/bitritter/package.nix
+++ b/pkgs/by-name/bi/bitritter/package.nix
@@ -16,7 +16,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "bitritter";
-  version = "2026-10";
+  version = "2026-10-pre";
 
   __structuredAttrs = true;
 
@@ -24,12 +24,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Chfkch";
     repo = "bitritter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-V3ZpYEAlj+fWbRenNZPyUeLsRCJ0kGp5c05RPmzgz0g=";
+    hash = "sha256-oGckLZxCtUWW+o6QKoQUrzb1C0LJny91M0vlz6PaajY=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-HhvErKWQUQD7Y5skokTBsZVoXqRuoOCiDfJ5SY+trTE=";
+    hash = "sha256-tzR9auHlW42a7L8fd7tbx2wiulRu9qN8sgUwuYBhXuk=";
   };
 
   strictDeps = true;
