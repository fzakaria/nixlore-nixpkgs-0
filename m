From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_ocamlPackages.tw:_1.2.0_=E2=86=92_1.3.0?=
Date: Mon, 07 Dec 2026 06:07:44 +0000
Message-ID: <598622.patch.3f1c6cffda2b@nixpkgs.nixlore.dev>
In-Reply-To: <598622@nixpkgs.nixlore.dev>
References: <598622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598622/commits/3f1c6cffda2b3507e4795ab6e4bd6d6ec70e9a1b
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/tw/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/tw/default.nix b/pkgs/development/ocaml-modules/tw/default.nix
index d61ee43c091b..78941ea50f3e 100644
--- a/pkgs/development/ocaml-modules/tw/default.nix
+++ b/pkgs/development/ocaml-modules/tw/default.nix
@@ -10,7 +10,7 @@
 
 buildDunePackage (finalAttrs: {
   pname = "tw";
-  version = "1.2.0";
+  version = "1.3.0";
   minimalOCamlVersion = "5.2";
   __structuredAttrs = true;
 
@@ -18,7 +18,7 @@ buildDunePackage (finalAttrs: {
     owner = "samoht";
     repo = "tw";
     tag = finalAttrs.version;
-    hash = "sha256-lmEAl9XDKSAcT4qHpTTGienKcMUjqvYgrdPmXteHKAo=";
+    hash = "sha256-76nHSGcmdk2QCb65aOWl/waCgJQ1ndMSlIOuifmI7HU=";
   };
 
   propagatedBuildInputs = [ cascade ];
