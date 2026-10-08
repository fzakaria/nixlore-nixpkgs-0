From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/48] zztgo: remove redundant strictDeps
Date: Thu, 08 Oct 2026 18:33:48 +0000
Message-ID: <571819.patch.c7d74d522f10@nixpkgs.nixlore.dev>
In-Reply-To: <571819@nixpkgs.nixlore.dev>
References: <571819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571819/commits/c7d74d522f101d85fb94dc7f1e753a1375a20a4f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zz/zztgo/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/zz/zztgo/package.nix b/pkgs/by-name/zz/zztgo/package.nix
index 98afbef2a7a8..4e1fa02abca0 100644
--- a/pkgs/by-name/zz/zztgo/package.nix
+++ b/pkgs/by-name/zz/zztgo/package.nix
@@ -10,7 +10,6 @@ buildGoModule {
   version = "0-unstable-2020-05-29";
 
   __structuredAttrs = true;
-  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "benhoyt";
