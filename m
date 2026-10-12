From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.bindlib: fix license
Date: Mon, 12 Oct 2026 15:27:36 +0000
Message-ID: <573248.patch.f2c6eb90a6ca@nixpkgs.nixlore.dev>
In-Reply-To: <573248@nixpkgs.nixlore.dev>
References: <573248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573248/commits/f2c6eb90a6caad1f7dc1b44ee378bc5a326aa67b
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/development/ocaml-modules/bindlib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/bindlib/default.nix b/pkgs/development/ocaml-modules/bindlib/default.nix
index bf0efa0ae9a9..659dc93e50db 100644
--- a/pkgs/development/ocaml-modules/bindlib/default.nix
+++ b/pkgs/development/ocaml-modules/bindlib/default.nix
@@ -28,7 +28,7 @@ buildDunePackage (finalAttrs: {
   meta = {
     homepage = "https://rlepigre.github.io/ocaml-bindlib";
     description = "Efficient binder representation in Ocaml";
-    license = lib.licenses.gpl3;
+    license = lib.licenses.lgpl3Only;
     changelog = "https://github.com/rlepigre/ocaml-bindlib/raw/${finalAttrs.version}/CHANGELOG.md";
     maintainers = with lib.maintainers; [ bcdarwin ];
   };
