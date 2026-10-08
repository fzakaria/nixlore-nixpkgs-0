From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] iamb: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:37:33 +0000
Message-ID: <571730.patch.c1ad72d306b2@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/c1ad72d306b22a7851138387622761dcf0dc1e0c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ia/iamb/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ia/iamb/package.nix b/pkgs/by-name/ia/iamb/package.nix
index 9a26767bc0ea..121e849ea480 100644
--- a/pkgs/by-name/ia/iamb/package.nix
+++ b/pkgs/by-name/ia/iamb/package.nix
@@ -12,7 +12,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "0.0.12";
 
   __structuredAttrs = true;
-  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "ulyssa";
