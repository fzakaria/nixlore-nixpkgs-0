From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/19] tkgl: 1.2.1-unstable-2025-06-01 -> 1.2.1-unstable-2026-01-07
Date: Mon, 05 Jan 2026 23:19:02 +0000
Message-ID: <477313.patch.889fa3550c86@nixpkgs.nixlore.dev>
In-Reply-To: <477313@nixpkgs.nixlore.dev>
References: <477313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477313/commits/889fa3550c869038f5125f694c1858081c57de70
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tk/tkgl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tk/tkgl/package.nix b/pkgs/by-name/tk/tkgl/package.nix
index efdcb54d0c79..915df735331b 100644
--- a/pkgs/by-name/tk/tkgl/package.nix
+++ b/pkgs/by-name/tk/tkgl/package.nix
@@ -10,13 +10,13 @@
 
 tcl.mkTclDerivation {
   pname = "tkgl";
-  version = "1.2.1-unstable-2025-06-01";
+  version = "1.2.1-unstable-2026-01-07";
 
   src = fetchFromGitHub {
     owner = "3-manifolds";
     repo = "TkGL";
-    rev = "45bf16e6c28a070c70fc9a0eb8c47a0b6ff8a2e3";
-    hash = "sha256-AA5LZGhMTWmTZqI/wtycUYLsUe9BwO3voGMS7vGlCM0=";
+    rev = "e47636bc56f02ddca503f98abc65e31a0f0f0a7c";
+    hash = "sha256-Y5NIKWUjbtVn9qiVzc8TsKCm4M3KbNPiBjVTBWf7ALA=";
   };
 
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
