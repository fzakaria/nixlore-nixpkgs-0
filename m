From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ladybird: 0-unstable-2026-10-06 -> 0-unstable-2026-10-13
Date: Tue, 13 Oct 2026 22:03:05 +0000
Message-ID: <573793.patch.6e7f1e9947d2@nixpkgs.nixlore.dev>
In-Reply-To: <573793@nixpkgs.nixlore.dev>
References: <573793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573793/commits/6e7f1e9947d2812d2082b9e6aabca547a84eca21
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/ladybird/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
index 843b6ad9fed5..a46f29ea26d5 100644
--- a/pkgs/by-name/la/ladybird/package.nix
+++ b/pkgs/by-name/la/ladybird/package.nix
@@ -77,18 +77,18 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ladybird";
-  version = "0-unstable-2026-10-06";
+  version = "0-unstable-2026-10-13";
 
   src = fetchFromGitHub {
     owner = "LadybirdBrowser";
     repo = "ladybird";
-    rev = "37073e789a856bcb542427cd69f3442bb22adcc8";
-    hash = "sha256-oufMcoJn09IWlDWbyjyOXw6oIKcotNkMbSyzRzTx4k8=";
+    rev = "7f3827a786065feae9263d9b4e966c1623dd1e7f";
+    hash = "sha256-g08Oa9CfFtBQ7ly6j5YLNDKR5nYDXYf8ssJ7F3ND14U=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-EvFltK5xHWcAP67iuosI4YqngiMrX+kaocl3wutM2GU=";
+    hash = "sha256-88/dFaJz3TOCxtJ/yQUHcVN723GNDaQL1M4CYLw4cBU=";
   };
 
   patches = [
