From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rattler-build: 0.77.0 -> 0.81.0
Date: Wed, 25 Nov 2026 04:50:52 +0000
Message-ID: <592819.patch.f7e2c2ab5849@nixpkgs.nixlore.dev>
In-Reply-To: <592819@nixpkgs.nixlore.dev>
References: <592819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592819/commits/f7e2c2ab5849011ecf9b1e5a4fb8a9d59cc8562a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rattler-build/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/rattler-build/package.nix b/pkgs/by-name/ra/rattler-build/package.nix
index fae3030271a6..41ce376c3ea5 100644
--- a/pkgs/by-name/ra/rattler-build/package.nix
+++ b/pkgs/by-name/ra/rattler-build/package.nix
@@ -16,7 +16,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rattler-build";
-  version = "0.77.0";
+  version = "0.81.0";
 
   __structuredAttrs = true;
 
@@ -24,10 +24,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "prefix-dev";
     repo = "rattler-build";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hMK5WO1wuwGdTVPxl/XuX+xTI/hHC82oK54dFhGZP4I=";
+    hash = "sha256-6qWzXccWUikPsCDXgpjcVwSnmXS8a1dpql0QQQmM13s=";
   };
 
-  cargoHash = "sha256-AXwEo27kpKrr/baFjH7dczRngTL9EBWMh2SBnqLQBGk=";
+  cargoHash = "sha256-+fWH6WokG654Moq5mt+XLaSaALCrafjiOyoVBDCCSVA=";
 
   doCheck = false; # test requires network access
 
