From: "Vinay Mehta" <14790730+vimeh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] herdr: 0.9.1 -> 0.9.3
Date: Thu, 01 Oct 2026 20:24:30 +0000
Message-ID: <569162.patch.3ddaa7aa1c5b@nixpkgs.nixlore.dev>
In-Reply-To: <569162@nixpkgs.nixlore.dev>
References: <569162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569162/commits/3ddaa7aa1c5bb78567c20a51c809043ed3b85f51
X-GitHub-Login: vimeh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:
https://github.com/herdrdev/herdr/releases/tag/v0.9.2
https://github.com/herdrdev/herdr/releases/tag/v0.9.3

Assisted-by: Pi (OpenAI gpt-6-astra)
---
 pkgs/by-name/he/herdr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/he/herdr/package.nix b/pkgs/by-name/he/herdr/package.nix
index b94140bb115e..760d1bc769ad 100644
--- a/pkgs/by-name/he/herdr/package.nix
+++ b/pkgs/by-name/he/herdr/package.nix
@@ -13,7 +13,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "herdr";
-  version = "0.9.1";
+  version = "0.9.3";
 
   __structuredAttrs = true;
 
@@ -21,10 +21,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "herdrdev";
     repo = "herdr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-N6+kprfWRyh0AkAiopkGsNXUGGORyPVFHEaDHCpGQs8=";
+    hash = "sha256-uu452Xe23pSvFk7w7fKPjiaqY5QenUIljao2SFAxpc0=";
   };
 
-  cargoHash = "sha256-1VAmsDE3zeU0wMVQKleQcd/zq8/k/oor8tasrsRQfeY=";
+  cargoHash = "sha256-+gTWtEheyuI59yf2PqRbcbcFIW+/cYb7zZ2mPv2VN0Y=";
 
   zigDeps = zig_0_16.fetchDeps {
     inherit (finalAttrs) pname version;
