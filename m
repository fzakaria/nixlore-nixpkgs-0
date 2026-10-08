From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/48] backrest: remove redundant strictDeps
Date: Thu, 08 Oct 2026 18:33:04 +0000
Message-ID: <571819.patch.f07cf99c5023@nixpkgs.nixlore.dev>
In-Reply-To: <571819@nixpkgs.nixlore.dev>
References: <571819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571819/commits/f07cf99c5023cdddad6d6559e5f1027ae6bc80f9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/backrest/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ba/backrest/package.nix b/pkgs/by-name/ba/backrest/package.nix
index 9157c8e337a5..3769f03ead7a 100644
--- a/pkgs/by-name/ba/backrest/package.nix
+++ b/pkgs/by-name/ba/backrest/package.nix
@@ -97,7 +97,6 @@ buildGoModule (finalAttrs: {
     ;
 
   __structuredAttrs = true;
-  strictDeps = true;
 
   patches = [
     # https://github.com/garethgeorge/backrest/pull/1293
