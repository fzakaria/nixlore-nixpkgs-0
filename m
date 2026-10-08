From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] kibot: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:47:33 +0000
Message-ID: <571869.patch.4dc33c63732c@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/4dc33c63732ce5c74a3a7ecd3447b7c3adfbc174
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kibot/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ki/kibot/package.nix b/pkgs/by-name/ki/kibot/package.nix
index 7b642ff11caa..bef710fb8f50 100644
--- a/pkgs/by-name/ki/kibot/package.nix
+++ b/pkgs/by-name/ki/kibot/package.nix
@@ -76,8 +76,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     extraArgs = [ "--version-regex=v(\\d.\\d.\\d)" ];
   };
 
-  __structuredAttrs = true;
-
   meta = {
     description = "Tool for generating fabrication and documentation files for KiCad";
     homepage = "https://github.com/INTI-CMNB/KiBot";
