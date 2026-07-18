From: "Arik" <40479733+ArikRahman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] jank: fix versioning
Date: Sat, 18 Jul 2026 04:18:14 +0000
Message-ID: <543118.patch.4a9f529cc338@nixpkgs.nixlore.dev>
In-Reply-To: <543118@nixpkgs.nixlore.dev>
References: <543118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543118/commits/4a9f529cc3386d45ea46ea000c91d963ba4cdfd5
X-GitHub-Login: ArikRahman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jank/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ja/jank/package.nix b/pkgs/by-name/ja/jank/package.nix
index b090e0449104..6b62dde385a2 100644
--- a/pkgs/by-name/ja/jank/package.nix
+++ b/pkgs/by-name/ja/jank/package.nix
@@ -35,7 +35,7 @@ let
 in
 llvmPackages.stdenv.mkDerivation (finalAttrs: {
   pname = "jank";
-  version = "unstable-0.1-alpha-2026-05-22";
+  version = "0.1.0";
 
   # add these two lines to satisfy nix tests, and remember to nix fmt before commit
   __structuredAttrs = true;
