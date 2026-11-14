From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] honeymarker: 0.2.12 -> 0.2.13
Date: Sat, 14 Nov 2026 08:42:26 +0000
Message-ID: <588023.patch.8f1a2cffbbeb@nixpkgs.nixlore.dev>
In-Reply-To: <588023@nixpkgs.nixlore.dev>
References: <588023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588023/commits/8f1a2cffbbeb5f85b58be683e1b9ba73f700539a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/honeymarker/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ho/honeymarker/package.nix b/pkgs/by-name/ho/honeymarker/package.nix
index 9452a9cde583..0e21b30bba4b 100644
--- a/pkgs/by-name/ho/honeymarker/package.nix
+++ b/pkgs/by-name/ho/honeymarker/package.nix
@@ -5,14 +5,14 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "honeymarker";
-  version = "0.2.12";
-  vendorHash = "sha256-jtDjy8Y2S5/Ujtv+dtoRZ4SP66sSP7yer97fwdNZEpg=";
+  version = "0.2.13";
+  vendorHash = "sha256-W6XVd68MS0ungMgam8jefYMVhyiN6/DB+bliFzs2rdk=";
 
   src = fetchFromGitHub {
     owner = "honeycombio";
     repo = "honeymarker";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-28NCAtx3MHlwm44IUlI0DzUaycH9cPN8ZdEhhQtdciU=";
+    hash = "sha256-ywpxPYK7qn4LTSwQyJIZ3aTOmtl9k4D2DGO1VhBtRbc=";
   };
 
   meta = {
