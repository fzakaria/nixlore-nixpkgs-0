From: "Adib Hanna" <adibhanna@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zennotes-desktop: 2.70.0 -> 2.76.0
Date: Sun, 18 Oct 2026 23:45:56 +0000
Message-ID: <575797.patch.48ba825f6b84@nixpkgs.nixlore.dev>
In-Reply-To: <575797@nixpkgs.nixlore.dev>
References: <575797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575797/commits/48ba825f6b848e7357bed011d851df90ac8ae7bd
X-GitHub-Login: adibhanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zennotes-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zennotes-desktop/package.nix b/pkgs/by-name/ze/zennotes-desktop/package.nix
index 061030d79a22..d8cee45a737a 100644
--- a/pkgs/by-name/ze/zennotes-desktop/package.nix
+++ b/pkgs/by-name/ze/zennotes-desktop/package.nix
@@ -13,14 +13,14 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "zennotes-desktop";
-  version = "2.70.0";
-  npmDepsHash = "sha256-tEr7+dWpnVRUhdWEH0d0t36bUs/uxBGkprv6837Fa4c=";
+  version = "2.76.0";
+  npmDepsHash = "sha256-+YIl5sLuW+W4vdMoD1OFsvfMKLQWHQol0oNArZomkGU=";
 
   src = fetchFromGitHub {
     owner = "ZenNotes";
     repo = "zennotes";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aU+Z3KRkqkCRft7bUxscv3UCKtQuTSZQsxViGM3EoT8=";
+    hash = "sha256-r+X7LhJeuGiQ6fd0JB2klSRA1Ols89YaL40gKwF5Ey0=";
   };
 
   npmWorkspace = "apps/desktop";
