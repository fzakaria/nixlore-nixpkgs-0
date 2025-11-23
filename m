From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vsmartcard-vpcd: 0.9-unstable-2025-01-25 -> 0.10
Date: Sun, 23 Nov 2025 02:52:59 +0000
Message-ID: <464165.patch.1e97ad42edc1@nixpkgs.nixlore.dev>
In-Reply-To: <464165@nixpkgs.nixlore.dev>
References: <464165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464165/commits/1e97ad42edc1d20df04b83e7f85b14c8e0fff326
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vs/vsmartcard-vpcd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vs/vsmartcard-vpcd/package.nix b/pkgs/by-name/vs/vsmartcard-vpcd/package.nix
index a3f78c82d9ab..6ac2a3f67935 100644
--- a/pkgs/by-name/vs/vsmartcard-vpcd/package.nix
+++ b/pkgs/by-name/vs/vsmartcard-vpcd/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vsmartcard-vpcd";
-  version = "0.9-unstable-2025-01-25";
+  version = "0.10";
 
   src = fetchFromGitHub {
     owner = "frankmorgner";
     repo = "vsmartcard";
-    rev = "7369dae26bcb709845003ae2128b8db9df7031ae";
-    hash = "sha256-mfw/Yv12ceBVZIyAKJqBh+w4otj3rYYZbJUjKRLcsr4=";
+    tag = "virtualsmartcard-${finalAttrs.version}";
+    hash = "sha256-+BrX2aqByUvIUbN4K+sdq9bH29FD2rtTt4q+URPgx7A=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/virtualsmartcard";
