From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] koffan: 2.15.0 -> 2.17.0
Date: Mon, 19 Oct 2026 19:13:15 +0000
Message-ID: <576074.patch.8f170eb084a1@nixpkgs.nixlore.dev>
In-Reply-To: <576074@nixpkgs.nixlore.dev>
References: <576074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576074/commits/8f170eb084a143738f8d4de9b9893ebfdd4ce241
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/koffan/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ko/koffan/package.nix b/pkgs/by-name/ko/koffan/package.nix
index a89c2437e6d0..1c2d64569d9c 100644
--- a/pkgs/by-name/ko/koffan/package.nix
+++ b/pkgs/by-name/ko/koffan/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "koffan";
-  version = "2.15.0";
+  version = "2.17.0";
 
   src = fetchFromGitHub {
     owner = "PanSalut";
     repo = "Koffan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GusCOYqYDH13EhD23DKvFX08D57BWeN9CH046DxfnSI=";
+    hash = "sha256-9+SrTmWQMcTHTjmsLDQ4F1grRwX7I3IIw4mhyph2kqE=";
   };
 
-  vendorHash = "sha256-qVZOnA5yA8/CQ2T56i+SViPuj7y66zcss0jZOpnx/GU=";
+  vendorHash = "sha256-Phs9xPBfCbkMAXHTJNHy4F7xRGxrWNmJ9h9SfczoCNQ=";
 
   passthru = {
     updateScript = nix-update-script { };
