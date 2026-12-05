From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] url-parser: 2.1.25 -> 2.1.26
Date: Sat, 05 Dec 2026 09:15:38 +0000
Message-ID: <597857.patch.19619e1f64ed@nixpkgs.nixlore.dev>
In-Reply-To: <597857@nixpkgs.nixlore.dev>
References: <597857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597857/commits/19619e1f64edd0cf50785483086a06f740bca1f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/url-parser/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ur/url-parser/package.nix b/pkgs/by-name/ur/url-parser/package.nix
index b21653f694bb..11843ec44a5c 100644
--- a/pkgs/by-name/ur/url-parser/package.nix
+++ b/pkgs/by-name/ur/url-parser/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "url-parser";
-  version = "2.1.25";
+  version = "2.1.26";
 
   src = fetchFromGitHub {
     owner = "thegeeklab";
     repo = "url-parser";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TpesNTrHpSVZW141C4UbbeVib6wVP0ct+F6+Eil1Sk8=";
+    hash = "sha256-E9KXXl0RM2NItwTXgfCZkADGBEh+wpgc7vEDt8odghA=";
   };
 
   vendorHash = "sha256-gD3TWp5XANdnBMQYnsdV/KlESa7OMihGLOrI/A9BQFs=";
