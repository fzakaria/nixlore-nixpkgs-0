From: "GitHub Actions" <actions@github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] middledrag: 1.4.3
Date: Thu, 08 Jan 2026 03:26:22 +0000
Message-ID: <477963.patch.520deefe169c@nixpkgs.nixlore.dev>
In-Reply-To: <477963@nixpkgs.nixlore.dev>
References: <477963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477963/commits/520deefe169c6ffc82889a423cc7d1b44ccab5ac
X-GitHub-Login: NullPointerDepressiveDisorder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/middledrag/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/middledrag/package.nix b/pkgs/by-name/mi/middledrag/package.nix
index d00cccd99afa..60acb3b3d362 100644
--- a/pkgs/by-name/mi/middledrag/package.nix
+++ b/pkgs/by-name/mi/middledrag/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "middledrag";
-  version = "1.4.2.5";
+  version = "1.4.3";
 
   src = fetchurl {
     url = "https://github.com/NullPointerDepressiveDisorder/MiddleDrag/releases/download/v${finalAttrs.version}/MiddleDrag-${finalAttrs.version}.pkg";
-    hash = "sha256-Q7/Js6lqArHcftJCuTcvWofY1aYNdJSWeIxvsG+sqEc=";
+    hash = "sha256-CZb18sU0RvTsaJ9BSThJeJv/Gr/06jhkdJ9Gt/pqyZ4=";
   };
 
   strictDeps = true;
