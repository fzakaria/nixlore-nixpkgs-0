From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wmderlandc: unstable-2020-07-17 -> 1.0.5
Date: Sat, 29 Aug 2026 18:21:41 +0000
Message-ID: <557774.patch.93c00f06a04a@nixpkgs.nixlore.dev>
In-Reply-To: <557774@nixpkgs.nixlore.dev>
References: <557774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557774/commits/93c00f06a04a13c49403a1a553671cf196ff3a55
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/aesophor/wmderland/releases/tag/1.0.5
Diff: https://github.com/aesophor/wmderland/compare/a40a3505dd735b401d937203ab6d8d1978307d72...1.0.5
---
 pkgs/by-name/wm/wmderlandc/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wm/wmderlandc/package.nix b/pkgs/by-name/wm/wmderlandc/package.nix
index ec3bb2c4e144..347da3399242 100644
--- a/pkgs/by-name/wm/wmderlandc/package.nix
+++ b/pkgs/by-name/wm/wmderlandc/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wmderlandc";
-  version = "unstable-2020-07-17";
+  version = "1.0.5";
 
   src = fetchFromGitHub {
     owner = "aesophor";
     repo = "wmderland";
-    rev = "a40a3505dd735b401d937203ab6d8d1978307d72";
-    sha256 = "0npmlnybblp82mfpinjbz7dhwqgpdqc1s63wc1zs8mlcs19pdh98";
+    tag = finalAttrs.version;
+    hash = "sha256-kzd5Wo+HruPC8R7UENyvjTOXBs0gmYWd5wVykr/DQHY=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/ipc-client";
@@ -32,6 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Tiny program to interact with wmderland";
     homepage = "https://github.com/aesophor/wmderland/tree/master/ipc-client";
+    changelog = "https://github.com/aesophor/wmderland/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ takagiy ];
