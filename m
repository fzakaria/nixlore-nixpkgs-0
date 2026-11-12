From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plantuml-server: 1.2026.9 -> 1.2026.10
Date: Thu, 12 Nov 2026 04:04:46 +0000
Message-ID: <587015.patch.3bf8542d0a77@nixpkgs.nixlore.dev>
In-Reply-To: <587015@nixpkgs.nixlore.dev>
References: <587015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587015/commits/3bf8542d0a77828179c53eddd3e4de6e94caa0a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plantuml-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/plantuml-server/package.nix b/pkgs/by-name/pl/plantuml-server/package.nix
index 919605c4125c..cade6a68a07e 100644
--- a/pkgs/by-name/pl/plantuml-server/package.nix
+++ b/pkgs/by-name/pl/plantuml-server/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "plantuml-server";
-  version = "1.2026.9";
+  version = "1.2026.10";
 
   src = fetchurl {
     url = "https://github.com/plantuml/plantuml-server/releases/download/v${finalAttrs.version}/plantuml-v${finalAttrs.version}.war";
-    hash = "sha256-YcLrJd83Ub5Ud0fc+4SuKwlu24rOrts7sWbv/h1LkuI=";
+    hash = "sha256-7QIA0rrETRLPXx5LX1a2M9UzGbU0/ux3CAlxdxSJ3yE=";
   };
 
   dontUnpack = true;
