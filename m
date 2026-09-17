From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] salmon: fix license
Date: Thu, 17 Sep 2026 11:06:45 +0000
Message-ID: <564174.patch.8dfce43769c4@nixpkgs.nixlore.dev>
In-Reply-To: <564174@nixpkgs.nixlore.dev>
References: <564174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564174/commits/8dfce43769c4a9304f9b88881b3e47d5ad7a33f5
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/sa/salmon/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sa/salmon/package.nix b/pkgs/by-name/sa/salmon/package.nix
index f63e4a0a48ef..5bc404575acf 100644
--- a/pkgs/by-name/sa/salmon/package.nix
+++ b/pkgs/by-name/sa/salmon/package.nix
@@ -119,7 +119,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://combine-lab.github.io/salmon";
     downloadPage = "https://github.com/COMBINE-lab/salmon/releases";
     changelog = "https://github.com/COMBINE-lab/salmon/releases/tag/" + "v${finalAttrs.version}";
-    license = lib.licenses.gpl3Only;
+    license = lib.licenses.bsd3;
     platforms = lib.platforms.all;
     maintainers = [ ];
   };
