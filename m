From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jwx: 4.7.0 -> 4.7.2
Date: Mon, 07 Dec 2026 09:04:40 +0000
Message-ID: <598662.patch.15befed7830e@nixpkgs.nixlore.dev>
In-Reply-To: <598662@nixpkgs.nixlore.dev>
References: <598662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598662/commits/15befed7830e90aeb12677793cf6fbd254cb96ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jw/jwx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jw/jwx/package.nix b/pkgs/by-name/jw/jwx/package.nix
index 362d8a995afd..d0c9ffaf3aac 100644
--- a/pkgs/by-name/jw/jwx/package.nix
+++ b/pkgs/by-name/jw/jwx/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "jwx";
-  version = "4.7.0";
+  version = "4.7.2";
 
   src = fetchFromGitHub {
     owner = "lestrrat-go";
     repo = "jwx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7+gck61JVMA1ac4SlkNsZEoxwE7L4sA3RIO1iz2qQJ4=";
+    hash = "sha256-p/kvoLaYVGUEz4D5zTD8gFRB7Q+jMFsfancK8IomjkU=";
   };
 
-  vendorHash = "sha256-8GmChvWJdsRS6TdYD1vfFr5wrHTfTR4zCHkFRg2lmzI=";
+  vendorHash = "sha256-YzL1su+LvXExG1uVToc7Hal6uHLFgFOgh87/CcK58WQ=";
 
   sourceRoot = "${finalAttrs.src.name}/cmd/jwx";
 
