From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hexagonrpc: fix meta.mainProgram
Date: Mon, 01 Dec 2025 11:57:23 +0000
Message-ID: <466785.patch.e56ee858689d@nixpkgs.nixlore.dev>
In-Reply-To: <466785@nixpkgs.nixlore.dev>
References: <466785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466785/commits/e56ee858689d3d680882d1da919414be363314ad
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Append missing `d` to the bin name

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/he/hexagonrpc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/hexagonrpc/package.nix b/pkgs/by-name/he/hexagonrpc/package.nix
index ec90538b4205..fd21a813f146 100644
--- a/pkgs/by-name/he/hexagonrpc/package.nix
+++ b/pkgs/by-name/he/hexagonrpc/package.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/linux-msm/hexagonrpc";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ matthewcroughan ];
-    mainProgram = "hexagonrpc";
+    mainProgram = "hexagonrpcd";
     platforms = lib.platforms.all;
   };
 })
