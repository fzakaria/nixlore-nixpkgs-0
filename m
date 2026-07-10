From: "Aietes" <stefan@standa.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smux: 0.3.1 -> 0.4.0
Date: Fri, 10 Jul 2026 12:24:58 +0000
Message-ID: <540314.patch.d62b21ecd9b2@nixpkgs.nixlore.dev>
In-Reply-To: <540314@nixpkgs.nixlore.dev>
References: <540314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540314/commits/d62b21ecd9b2968684b84eac5ee6c96dd38afe0d
X-GitHub-Login: Aietes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smux/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sm/smux/package.nix b/pkgs/by-name/sm/smux/package.nix
index 4bc93de97d24..96532da7251b 100644
--- a/pkgs/by-name/sm/smux/package.nix
+++ b/pkgs/by-name/sm/smux/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "smux";
-  version = "0.3.1";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "Aietes";
     repo = "smux";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mc7sspGN4Wf8Jn995S/jsZ0v1s5kgJ0ASn9iGbzH13U=";
+    hash = "sha256-oEnlxIRk41hqkoIqcJAIqm5VcGvXJ29M1pfz2tj+S48=";
   };
 
-  cargoHash = "sha256-nUJwIOdVmZR+inDz4kYpPTFXREyZyf891ATed6UFIJo=";
+  cargoHash = "sha256-P4uzdP4eOlL6TDOSzVf8s6U9DyO0HbAdGIcObDC06fU=";
 
   __structuredAttrs = true;
   strictDeps = true;
