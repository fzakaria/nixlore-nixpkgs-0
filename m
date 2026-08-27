From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ctlptl: 0.9.4 -> 0.9.5
Date: Thu, 27 Aug 2026 02:55:45 +0000
Message-ID: <556900.patch.4118fe2269bb@nixpkgs.nixlore.dev>
In-Reply-To: <556900@nixpkgs.nixlore.dev>
References: <556900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556900/commits/4118fe2269bb473f7334e0a5c35b02893c6f319d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ct/ctlptl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ct/ctlptl/package.nix b/pkgs/by-name/ct/ctlptl/package.nix
index e28db468f5ae..74d4e14c9ae9 100644
--- a/pkgs/by-name/ct/ctlptl/package.nix
+++ b/pkgs/by-name/ct/ctlptl/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "ctlptl";
-  version = "0.9.4";
+  version = "0.9.5";
 
   src = fetchFromGitHub {
     owner = "tilt-dev";
     repo = "ctlptl";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-/E1E3agKPYIgBjhUDGr2eKmoWH3tAbx+eSQRnDja2k0=";
+    hash = "sha256-q7RQupB9rfWkloLd4Cgp8i4kSL/OE4qmFltUu0MdBaM=";
   };
 
-  vendorHash = "sha256-uARktb9Umo/SkJ8UvbOZhNSYb2ooXFybHhtY4xIVSFs=";
+  vendorHash = "sha256-dGdKVC3WDin+EvfqI2YORty64etrBwzEG2m13jyyeFs=";
 
   nativeBuildInputs = [ installShellFiles ];
 
