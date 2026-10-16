From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clojure-lsp: 2026.07.06-14.34.19 -> 2026.10.15-11.42.38
Date: Fri, 16 Oct 2026 05:50:20 +0000
Message-ID: <574714.patch.49636df95b2c@nixpkgs.nixlore.dev>
In-Reply-To: <574714@nixpkgs.nixlore.dev>
References: <574714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574714/commits/49636df95b2ce94566c24e424c79d0cbdcbd5d7b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clojure-lsp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clojure-lsp/package.nix b/pkgs/by-name/cl/clojure-lsp/package.nix
index e3ba66964d9f..15ba9746e48c 100644
--- a/pkgs/by-name/cl/clojure-lsp/package.nix
+++ b/pkgs/by-name/cl/clojure-lsp/package.nix
@@ -9,11 +9,11 @@
 
 buildGraalvmNativeImage (finalAttrs: {
   pname = "clojure-lsp";
-  version = "2026.07.06-14.34.19";
+  version = "2026.10.15-11.42.38";
 
   src = fetchurl {
     url = "https://github.com/clojure-lsp/clojure-lsp/releases/download/${finalAttrs.version}/clojure-lsp-standalone.jar";
-    hash = "sha256-GU92OeKzKm42Qy+6fMSpsSj0WInSrQVyVVFSPxZNaEY=";
+    hash = "sha256-ttTVSxtTvq93G3kfjZ+M/qa7YTrg3zNwiebXOHGOF5s=";
   };
 
   strictDeps = true;
