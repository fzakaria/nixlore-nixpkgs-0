From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/48] slurp-fediverse: remove redundant strictDeps
Date: Thu, 08 Oct 2026 18:33:37 +0000
Message-ID: <571819.patch.a48e3923f5cd@nixpkgs.nixlore.dev>
In-Reply-To: <571819@nixpkgs.nixlore.dev>
References: <571819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571819/commits/a48e3923f5cdfab5547d6f5c81eb9c2e7d7c2106
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slurp-fediverse/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/sl/slurp-fediverse/package.nix b/pkgs/by-name/sl/slurp-fediverse/package.nix
index ad6a26981c32..0a7433631627 100644
--- a/pkgs/by-name/sl/slurp-fediverse/package.nix
+++ b/pkgs/by-name/sl/slurp-fediverse/package.nix
@@ -8,7 +8,6 @@ buildGoModule (finalAttrs: {
   pname = "slurp";
   version = "1.1.1";
   __structuredAttrs = true;
-  strictDeps = true;
 
   src = fetchFromCodeberg {
     owner = "vyr";
