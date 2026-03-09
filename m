From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] exatorrent: hardcode finalAttrs.pname
Date: Mon, 09 Mar 2026 01:50:32 +0000
Message-ID: <498095.patch.6491f984bbcd@nixpkgs.nixlore.dev>
In-Reply-To: <498095@nixpkgs.nixlore.dev>
References: <498095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498095/commits/6491f984bbcde867ff8520811eb53946ff855ba7
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exatorrent/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ex/exatorrent/package.nix b/pkgs/by-name/ex/exatorrent/package.nix
index 0893501f2a9d..cd6b1167cd81 100644
--- a/pkgs/by-name/ex/exatorrent/package.nix
+++ b/pkgs/by-name/ex/exatorrent/package.nix
@@ -30,7 +30,7 @@ buildGoModule (finalAttrs: {
   npmDeps =
     if withUI then
       fetchNpmDeps {
-        name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
+        name = "exatorrent-${finalAttrs.version}-npm-deps";
         inherit (finalAttrs) src;
         sourceRoot = "${finalAttrs.src.name}/${finalAttrs.npmRoot}";
         hash = "sha256-eNrBKTW4KlLNf/Y9NTvGt5r28MG7SLGzUi+p9mOyrmI=";
