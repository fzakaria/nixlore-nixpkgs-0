From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] tack: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:38:25 +0000
Message-ID: <571730.patch.76cd90c3d025@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/76cd90c3d025ce7de67fb589c00305ce5e19fb8f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tack/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ta/tack/package.nix b/pkgs/by-name/ta/tack/package.nix
index 4d686409dfa9..4a5668a01fb9 100644
--- a/pkgs/by-name/ta/tack/package.nix
+++ b/pkgs/by-name/ta/tack/package.nix
@@ -15,7 +15,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   __structuredAttrs = true;
-  strictDeps = true;
 
   cargoHash = "sha256-xTSLcORGg6nUzi+1Th74+/egs/zKT4qmnemLUosCtXQ=";
 
