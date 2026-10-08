From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] emmylua-formatter: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:37:21 +0000
Message-ID: <571730.patch.597d809c71b9@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/597d809c71b904c3e209f48ae55650fcfae76ca6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emmylua-formatter/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/em/emmylua-formatter/package.nix b/pkgs/by-name/em/emmylua-formatter/package.nix
index bda47bea431a..f12f3813f6e9 100644
--- a/pkgs/by-name/em/emmylua-formatter/package.nix
+++ b/pkgs/by-name/em/emmylua-formatter/package.nix
@@ -9,7 +9,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   inherit (emmylua-ls) version src cargoHash;
 
   __structuredAttrs = true;
-  strictDeps = true;
 
   buildAndTestSubdir = "crates/emmylua_formatter";
 
