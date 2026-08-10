From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wildergarden-maim: use pname instead of name
Date: Mon, 10 Aug 2026 09:20:10 +0000
Message-ID: <551075.patch.f35aa90c34dc@nixpkgs.nixlore.dev>
In-Reply-To: <551075@nixpkgs.nixlore.dev>
References: <551075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551075/commits/f35aa90c34dc8037bf334cbf040065f0349bdc5b
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wildergarden-maim/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wi/wildergarden-maim/package.nix b/pkgs/by-name/wi/wildergarden-maim/package.nix
index 7d7e9aa1367d..3663e3e7c31c 100644
--- a/pkgs/by-name/wi/wildergarden-maim/package.nix
+++ b/pkgs/by-name/wi/wildergarden-maim/package.nix
@@ -27,7 +27,7 @@ let
 in
 
 stdenv.mkDerivation (finalAttrs: {
-  name = "wildergarden-maim";
+  pname = "wildergarden-maim";
   version = "1.1.1-unstable-2026-07-23";
 
   strictDeps = true;
