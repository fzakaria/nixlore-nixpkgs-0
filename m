From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/48] yopass: remove redundant strictDeps
Date: Thu, 08 Oct 2026 18:33:47 +0000
Message-ID: <571819.patch.5e8d91149ac3@nixpkgs.nixlore.dev>
In-Reply-To: <571819@nixpkgs.nixlore.dev>
References: <571819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571819/commits/5e8d91149ac30258c3c37a6a30bbdd5b0dc08a75
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/yopass/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/yo/yopass/package.nix b/pkgs/by-name/yo/yopass/package.nix
index e9d8a99f0f06..c443a006fc1c 100644
--- a/pkgs/by-name/yo/yopass/package.nix
+++ b/pkgs/by-name/yo/yopass/package.nix
@@ -21,7 +21,6 @@ buildGoModule (finalAttrs: {
   pname = "yopass";
 
   __structuredAttrs = true;
-  strictDeps = true;
 
   vendorHash = "sha256-CFo/rI6M7pbjVK0AtL92UyehNgobfWkw61tDNvqpCLY=";
 
