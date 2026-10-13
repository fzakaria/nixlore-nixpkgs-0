From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geobug: 0.9.1 -> 0.9.2
Date: Tue, 13 Oct 2026 14:43:24 +0000
Message-ID: <573619.patch.257c26a32360@nixpkgs.nixlore.dev>
In-Reply-To: <573619@nixpkgs.nixlore.dev>
References: <573619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573619/commits/257c26a32360d94e4625393e96f2cfddd966729d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geobug/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/geobug/package.nix b/pkgs/by-name/ge/geobug/package.nix
index da3eac02e641..148aecc85b84 100644
--- a/pkgs/by-name/ge/geobug/package.nix
+++ b/pkgs/by-name/ge/geobug/package.nix
@@ -10,14 +10,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "geobug";
-  version = "0.9.1";
+  version = "0.9.2";
   pyproject = true;
 
   src = fetchFromCodeberg {
     owner = "tpikonen";
     repo = "geobug";
     tag = finalAttrs.version;
-    hash = "sha256-u9+tCKE5zhX6PGl1IsYcqCT0Q1p/eP+V68N6ggAgDoQ=";
+    hash = "sha256-6UQkmoDtbBFXfbTXLeeBpmCTVJKFrRONpErW/F1eW2c=";
   };
 
   nativeBuildInputs = [
