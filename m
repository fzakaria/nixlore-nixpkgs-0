From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-drive-ocamlfuse: 0.9.0 -> 0.9.1
Date: Thu, 23 Jul 2026 00:47:13 +0000
Message-ID: <544730.patch.a67db6d755b9@nixpkgs.nixlore.dev>
In-Reply-To: <544730@nixpkgs.nixlore.dev>
References: <544730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544730/commits/a67db6d755b9b5a8fa2bfd55c0ba7253d8f58b6a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/google-drive-ocamlfuse/default.nix             | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/google-drive-ocamlfuse/default.nix b/pkgs/applications/networking/google-drive-ocamlfuse/default.nix
index 4260630190a4..36571217313c 100644
--- a/pkgs/applications/networking/google-drive-ocamlfuse/default.nix
+++ b/pkgs/applications/networking/google-drive-ocamlfuse/default.nix
@@ -14,7 +14,7 @@
 
 buildDunePackage (finalAttrs: {
   pname = "google-drive-ocamlfuse";
-  version = "0.9.0";
+  version = "0.9.1";
 
   minimalOCamlVersion = "4.13";
 
@@ -22,7 +22,7 @@ buildDunePackage (finalAttrs: {
     owner = "astrada";
     repo = "google-drive-ocamlfuse";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nTZdE9F6ufQ/O/Ck6fzoK65uZ0ylMR6HkwKsBNRDjMs=";
+    hash = "sha256-Si2SLrXZ3QbpIJwE8UHyhqXhR7c/UUAgtXns9aJc5xU=";
   };
 
   doCheck = lib.versionAtLeast ocaml.version "4.14";
