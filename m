From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] luajit: add __structuredAttrs, strictDeps
Date: Wed, 14 Oct 2026 03:35:07 +0000
Message-ID: <573867.patch.8ea3a1887f2a@nixpkgs.nixlore.dev>
In-Reply-To: <573867@nixpkgs.nixlore.dev>
References: <573867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573867/commits/8ea3a1887f2aede37df8e19d6653bfbca8f2947e
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/luajit/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/interpreters/luajit/default.nix b/pkgs/development/interpreters/luajit/default.nix
index 3c6c675c9605..503f33577653 100644
--- a/pkgs/development/interpreters/luajit/default.nix
+++ b/pkgs/development/interpreters/luajit/default.nix
@@ -68,6 +68,8 @@ in
 stdenv.mkDerivation (finalAttrs: {
   pname = "luajit";
   inherit version src;
+  __structuredAttrs = true;
+  strictDeps = true;
 
   luaversion = "5.1";
 
