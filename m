From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] incus-compose: 1.3.1 -> 1.3.2
Date: Sat, 05 Sep 2026 17:51:40 +0000
Message-ID: <560273.patch.6a872395b29e@nixpkgs.nixlore.dev>
In-Reply-To: <560273@nixpkgs.nixlore.dev>
References: <560273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560273/commits/6a872395b29ef5a40cf35e45c1c3ce7d8061dace
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/lxc/incus-compose/blob/refs/tags/v1.3.2/CHANGELOG.md
---
 pkgs/by-name/in/incus-compose/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/incus-compose/package.nix b/pkgs/by-name/in/incus-compose/package.nix
index 91ae4ac3bfed..196e10e2f471 100644
--- a/pkgs/by-name/in/incus-compose/package.nix
+++ b/pkgs/by-name/in/incus-compose/package.nix
@@ -7,14 +7,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "incus-compose";
-  version = "1.3.1";
+  version = "1.3.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "lxc";
     repo = "incus-compose";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/DEiThSCs6qvSokIG47VwhWH6zlOnZxZjopJXY6F9To=";
+    hash = "sha256-2mKWKFcWxWFqJx2N8+dhhes1AxjfmGLPEQzgKW2Bo04=";
   };
 
   vendorHash = "sha256-ji1QGBQWDpHJ+kMS/TK7cNFyqeEcBQK9fn1F5zenIBc=";
