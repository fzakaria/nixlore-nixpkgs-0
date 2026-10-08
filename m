From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/48] molly-brown: remove redundant strictDeps
Date: Thu, 08 Oct 2026 18:33:28 +0000
Message-ID: <571819.patch.a1c3506a0e5f@nixpkgs.nixlore.dev>
In-Reply-To: <571819@nixpkgs.nixlore.dev>
References: <571819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571819/commits/a1c3506a0e5f57ec6606dc637c2728cb0bd8bd96
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/molly-brown/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/mo/molly-brown/package.nix b/pkgs/by-name/mo/molly-brown/package.nix
index aeb792cfdac9..9dfe3c6c0cdb 100644
--- a/pkgs/by-name/mo/molly-brown/package.nix
+++ b/pkgs/by-name/mo/molly-brown/package.nix
@@ -9,7 +9,6 @@ buildGoModule {
   pname = "molly-brown";
   version = "0-unstable-2023-02-10";
 
-  strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchgit {
