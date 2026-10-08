From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/48] remark42: remove redundant strictDeps
Date: Thu, 08 Oct 2026 18:33:33 +0000
Message-ID: <571819.patch.058e29113d30@nixpkgs.nixlore.dev>
In-Reply-To: <571819@nixpkgs.nixlore.dev>
References: <571819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571819/commits/058e29113d30904b9f285a62eac6e1bcb10f44ed
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remark42/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/re/remark42/package.nix b/pkgs/by-name/re/remark42/package.nix
index 56db00447ff8..ee8b0f9f71a8 100644
--- a/pkgs/by-name/re/remark42/package.nix
+++ b/pkgs/by-name/re/remark42/package.nix
@@ -69,8 +69,6 @@ buildGoModule (finalAttrs: {
   pname = "remark42";
   inherit version src;
 
-  strictDeps = true;
-
   modRoot = "backend";
 
   # build the main package in ./backend/app
