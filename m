From: "samuelskovbakke" <samuel@skovbakke.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fetch: add samuelskovbakke as maintainer
Date: Fri, 21 Aug 2026 19:32:42 +0000
Message-ID: <555176.patch.bca2c18737eb@nixpkgs.nixlore.dev>
In-Reply-To: <555176@nixpkgs.nixlore.dev>
References: <555176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555176/commits/bca2c18737eba9613fdbe3c3203fffea119c5cd1
X-GitHub-Login: samuelskovbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fetch/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fe/fetch/package.nix b/pkgs/by-name/fe/fetch/package.nix
index 13e80e78d502..e2b5d2a038f4 100644
--- a/pkgs/by-name/fe/fetch/package.nix
+++ b/pkgs/by-name/fe/fetch/package.nix
@@ -38,7 +38,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/areofyl/fetch";
     changelog = "https://github.com/areofyl/fetch/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.isc;
-    maintainers = with lib.maintainers; [ ghastrum ];
+    maintainers = with lib.maintainers; [
+      ghastrum
+      samuelskovbakke
+    ];
     mainProgram = "fetch";
     platforms = lib.platforms.linux;
   };
