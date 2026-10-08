From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] clipaste: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:37:10 +0000
Message-ID: <571730.patch.e469fc91735b@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/e469fc91735bff4d4829c082ddf4b7fd0b85b3f4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clipaste/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/cl/clipaste/package.nix b/pkgs/by-name/cl/clipaste/package.nix
index 3d511e35fd62..71aa625517ad 100644
--- a/pkgs/by-name/cl/clipaste/package.nix
+++ b/pkgs/by-name/cl/clipaste/package.nix
@@ -19,7 +19,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-N2QYxyJApXAeBnG1m3kNwm4d8ZOmjjhmOFF+x6E7as4=";
 
-  strictDeps = true;
   __structuredAttrs = true;
 
   checkFlags = [
