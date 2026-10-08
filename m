From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] losange: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:37:38 +0000
Message-ID: <571730.patch.13a4e1dde324@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/13a4e1dde324932227ca57d3b8d873aa69b69447
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/losange/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/lo/losange/package.nix b/pkgs/by-name/lo/losange/package.nix
index be9b2cee7f1a..f07168ebdbb1 100644
--- a/pkgs/by-name/lo/losange/package.nix
+++ b/pkgs/by-name/lo/losange/package.nix
@@ -24,7 +24,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "0.10.2";
 
   __structuredAttrs = true;
-  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "tymmesyde";
