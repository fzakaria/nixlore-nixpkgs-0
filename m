From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] readline70: enable structuredAttrs
Date: Wed, 12 Aug 2026 18:01:55 +0000
Message-ID: <551965.patch.a258bc7e3e49@nixpkgs.nixlore.dev>
In-Reply-To: <551965@nixpkgs.nixlore.dev>
References: <551965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551965/commits/a258bc7e3e4952664320c0b0730eea9a988cc20b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/readline/7.0.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/readline/7.0.nix b/pkgs/development/libraries/readline/7.0.nix
index 7a04c26ae76e..7c48c00b32ad 100644
--- a/pkgs/development/libraries/readline/7.0.nix
+++ b/pkgs/development/libraries/readline/7.0.nix
@@ -47,6 +47,8 @@ stdenv.mkDerivation rec {
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-std=gnu17";
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Library for interactive line editing";
 
