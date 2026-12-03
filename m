From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.httpcats: 0.3.4 -> 0.3.5
Date: Thu, 03 Dec 2026 16:31:53 +0000
Message-ID: <597106.patch.b6c6db9ed71c@nixpkgs.nixlore.dev>
In-Reply-To: <597106@nixpkgs.nixlore.dev>
References: <597106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597106/commits/b6c6db9ed71c52a9cb2eefa8451f2acbb44e880e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/httpcats/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/httpcats/default.nix b/pkgs/development/ocaml-modules/httpcats/default.nix
index faa1f613d1fe..088e341f4c1b 100644
--- a/pkgs/development/ocaml-modules/httpcats/default.nix
+++ b/pkgs/development/ocaml-modules/httpcats/default.nix
@@ -18,11 +18,11 @@
 
 buildDunePackage (finalAttrs: {
   pname = "httpcats";
-  version = "0.3.4";
+  version = "0.3.5";
 
   src = fetchurl {
     url = "https://github.com/robur-coop/httpcats/releases/download/v${finalAttrs.version}/httpcats-${finalAttrs.version}.tbz";
-    hash = "sha256-lYHXFn3E+c7ljuXaqptzRWFQSkhmgWnr71xu1bADE2Y=";
+    hash = "sha256-PePooqQNvBOWuh386FOH++UFmdVFsXuTsYUvKNGwXfE=";
   };
 
   propagatedBuildInputs = [
