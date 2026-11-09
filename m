From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flare-signal: 0.22.7 -> 0.22.8
Date: Mon, 09 Nov 2026 19:33:54 +0000
Message-ID: <585659.patch.019baa991ad6@nixpkgs.nixlore.dev>
In-Reply-To: <585659@nixpkgs.nixlore.dev>
References: <585659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585659/commits/019baa991ad66d8ee4b028d5d07957d463675dd7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/schmiddi-on-mobile/flare/-/compare/0.22.7...0.22.8

Changelog: https://gitlab.com/schmiddi-on-mobile/flare/-/blob/0.22.8/CHANGELOG.md
---
 pkgs/by-name/fl/flare-signal/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flare-signal/package.nix b/pkgs/by-name/fl/flare-signal/package.nix
index 1ccccf22f653..c718f46d36d0 100644
--- a/pkgs/by-name/fl/flare-signal/package.nix
+++ b/pkgs/by-name/fl/flare-signal/package.nix
@@ -27,18 +27,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "flare";
-  version = "0.22.7";
+  version = "0.22.8";
 
   src = fetchFromGitLab {
     owner = "schmiddi-on-mobile";
     repo = "flare";
     tag = finalAttrs.version;
-    hash = "sha256-ZPL75VZf5qClJ7QJ9zMdYIS+lYb9BQAUzLLdToUyoj4=";
+    hash = "sha256-yZqILhe/6ii+4zENilFrAISOy4cPCsYoXHoVQhgJndI=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-W5+4Ho2cGmnj0xNs+xfMHh3AVP+HS7RwyXS59nw0UMk=";
+    hash = "sha256-YE5+Eqt8bHUfinScPJtjzwOMZ3W2ddeFEnFA0MFH4nY=";
   };
 
   nativeBuildInputs = [
