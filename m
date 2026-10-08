From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] sequoia-sq: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:38:14 +0000
Message-ID: <571730.patch.cafe38da8cdc@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/cafe38da8cdc53b45b2c406511a30bac839c61dc
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sequoia-sq/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/se/sequoia-sq/package.nix b/pkgs/by-name/se/sequoia-sq/package.nix
index 0e33e8830caf..1c6b9bf21beb 100644
--- a/pkgs/by-name/se/sequoia-sq/package.nix
+++ b/pkgs/by-name/se/sequoia-sq/package.nix
@@ -26,7 +26,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-OLlQFm+uLjL13+2NZjXVB8htl7FzRPDbrB5D4uH1AY4=";
 
-  strictDeps = true;
   __structuredAttrs = true;
 
   nativeBuildInputs = [
