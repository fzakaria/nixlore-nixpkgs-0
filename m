From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] popcorn-cli: 1.3.30 -> 1.3.31
Date: Fri, 28 Aug 2026 19:44:40 +0000
Message-ID: <557485.patch.ca18302d75f6@nixpkgs.nixlore.dev>
In-Reply-To: <557485@nixpkgs.nixlore.dev>
References: <557485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557485/commits/ca18302d75f692ef59c87b9525e390a7129278cb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/popcorn-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/popcorn-cli/package.nix b/pkgs/by-name/po/popcorn-cli/package.nix
index ae54612bb51a..ab98f6c64065 100644
--- a/pkgs/by-name/po/popcorn-cli/package.nix
+++ b/pkgs/by-name/po/popcorn-cli/package.nix
@@ -10,13 +10,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "popcorn-cli";
-  version = "1.3.30";
+  version = "1.3.31";
 
   src = fetchFromGitHub {
     owner = "gpu-mode";
     repo = "popcorn-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8bP9oQiAoCqtUsqaMVUa6Y59wNw0hCszczbRSLraLg0=";
+    hash = "sha256-GX5uspmQIff9BeF4RIp6xpP/n08ZXIpFosBmM2vNjh0=";
   };
 
   cargoHash = "sha256-hVmsLNBZLXP6fqc30Q6ZAVYlLTIJKWujNStuEPFDeYk=";
