From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] markless: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:37:40 +0000
Message-ID: <571730.patch.a6b9ef0f4dda@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/a6b9ef0f4ddad60f98ac276627d9cf3a21c1e8a2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/markless/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ma/markless/package.nix b/pkgs/by-name/ma/markless/package.nix
index 4cc46c68a147..824a141f11ae 100644
--- a/pkgs/by-name/ma/markless/package.nix
+++ b/pkgs/by-name/ma/markless/package.nix
@@ -10,7 +10,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "0.9.29";
 
   __structuredAttrs = true;
-  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "jvanderberg";
