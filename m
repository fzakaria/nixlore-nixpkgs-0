From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renpy: 8.5.3.26051504-unstable-2026-05-17 -> 8.5.3.26051504
Date: Mon, 21 Sep 2026 12:12:34 +0000
Message-ID: <565517.patch.c84578885737@nixpkgs.nixlore.dev>
In-Reply-To: <565517@nixpkgs.nixlore.dev>
References: <565517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565517/commits/c84578885737f82966fac480684bfa59f77647d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/renpy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/renpy/package.nix b/pkgs/by-name/re/renpy/package.nix
index 107e3a4274a6..fe81e61de282 100644
--- a/pkgs/by-name/re/renpy/package.nix
+++ b/pkgs/by-name/re/renpy/package.nix
@@ -87,7 +87,7 @@ in
 stdenv.mkDerivation (finalAttrs: {
   pname = "renpy";
   # 8.5.3 tag is on fix branch, but we need new dependency lookup behavior (currently only on master branch)
-  version = "8.5.3.26051504-unstable-2026-05-17";
+  version = "8.5.3.26051504";
 
   src = fetchFromGitHub {
     owner = "renpy";
