From: "Aietes" <stefan@standa.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smux: 0.4.0 -> 0.6.0
Date: Wed, 15 Jul 2026 14:46:02 +0000
Message-ID: <542258.patch.85ba3905f125@nixpkgs.nixlore.dev>
In-Reply-To: <542258@nixpkgs.nixlore.dev>
References: <542258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542258/commits/85ba3905f12510aa4304ed2ab3dbb8e10fe13e39
X-GitHub-Login: Aietes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Aietes/smux/releases/tag/v0.5.0
https://github.com/Aietes/smux/releases/tag/v0.6.0
---
 pkgs/by-name/sm/smux/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sm/smux/package.nix b/pkgs/by-name/sm/smux/package.nix
index 96532da7251b..f27f4cff7af8 100644
--- a/pkgs/by-name/sm/smux/package.nix
+++ b/pkgs/by-name/sm/smux/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "smux";
-  version = "0.4.0";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "Aietes";
     repo = "smux";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oEnlxIRk41hqkoIqcJAIqm5VcGvXJ29M1pfz2tj+S48=";
+    hash = "sha256-W8EAWYBYlXjXfa3+JLRGQInqGesl1QbDcQXTKJWRZ88=";
   };
 
-  cargoHash = "sha256-P4uzdP4eOlL6TDOSzVf8s6U9DyO0HbAdGIcObDC06fU=";
+  cargoHash = "sha256-zH9XMVluagzJQZz0Ensoci5KR6jGQqCzvbFDopbIcsI=";
 
   __structuredAttrs = true;
   strictDeps = true;
