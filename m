From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] asphalt: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:36:58 +0000
Message-ID: <571730.patch.d3827f3300be@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/d3827f3300be81d53c8119757d90fcc7f091e369
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asphalt/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/as/asphalt/package.nix b/pkgs/by-name/as/asphalt/package.nix
index d67b1d2dca04..e3703eb518e7 100644
--- a/pkgs/by-name/as/asphalt/package.nix
+++ b/pkgs/by-name/as/asphalt/package.nix
@@ -11,7 +11,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "2.0.2";
 
   __structuredAttrs = true;
-  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "jackTabsCode";
