From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] popcorn-cli: 1.3.31 -> 1.3.32
Date: Fri, 18 Sep 2026 08:36:13 +0000
Message-ID: <564485.patch.00143b8faba2@nixpkgs.nixlore.dev>
In-Reply-To: <564485@nixpkgs.nixlore.dev>
References: <564485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564485/commits/00143b8faba2ac92bbf63a06d0055728d618df93
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/popcorn-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/popcorn-cli/package.nix b/pkgs/by-name/po/popcorn-cli/package.nix
index ab98f6c64065..dfab75b53add 100644
--- a/pkgs/by-name/po/popcorn-cli/package.nix
+++ b/pkgs/by-name/po/popcorn-cli/package.nix
@@ -10,13 +10,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "popcorn-cli";
-  version = "1.3.31";
+  version = "1.3.32";
 
   src = fetchFromGitHub {
     owner = "gpu-mode";
     repo = "popcorn-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GX5uspmQIff9BeF4RIp6xpP/n08ZXIpFosBmM2vNjh0=";
+    hash = "sha256-QLUgr1e6ExK/uSTm0bz2ThAJZ9cxo9rYo+BgJ/cjS5o=";
   };
 
   cargoHash = "sha256-hVmsLNBZLXP6fqc30Q6ZAVYlLTIJKWujNStuEPFDeYk=";
