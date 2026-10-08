From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/48] yanic: remove redundant strictDeps
Date: Thu, 08 Oct 2026 18:33:46 +0000
Message-ID: <571819.patch.6705b6f96345@nixpkgs.nixlore.dev>
In-Reply-To: <571819@nixpkgs.nixlore.dev>
References: <571819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571819/commits/6705b6f9634558eaad66c7d49eb40b574ce9d59d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yanic/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ya/yanic/package.nix b/pkgs/by-name/ya/yanic/package.nix
index fcbb542f680a..6e716b181456 100644
--- a/pkgs/by-name/ya/yanic/package.nix
+++ b/pkgs/by-name/ya/yanic/package.nix
@@ -10,7 +10,6 @@ buildGoModule (finalAttrs: {
   pname = "yanic";
   version = "1.9.0";
 
-  strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchFromCodeberg {
