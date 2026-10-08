From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] dssd: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:37:17 +0000
Message-ID: <571730.patch.4b44cb6418b0@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/4b44cb6418b03b6fe13c783b4b799b38c4c1630f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/dssd/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ds/dssd/package.nix b/pkgs/by-name/ds/dssd/package.nix
index 6cda022a43c0..d310a7d4a1c5 100644
--- a/pkgs/by-name/ds/dssd/package.nix
+++ b/pkgs/by-name/ds/dssd/package.nix
@@ -34,7 +34,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   __structuredAttrs = true;
-  strictDeps = true;
 
   meta = {
     description = "Dead Simple Secret Daemon";
