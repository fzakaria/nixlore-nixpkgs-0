From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flare-signal: 0.22.6 -> 0.22.7
Date: Thu, 22 Oct 2026 02:46:58 +0000
Message-ID: <577162.patch.6ca3c8252422@nixpkgs.nixlore.dev>
In-Reply-To: <577162@nixpkgs.nixlore.dev>
References: <577162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577162/commits/6ca3c8252422e230f18b6bd5fe10a6000cbc2997
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/schmiddi-on-mobile/flare/-/compare/0.22.6...0.22.7

Changelog: https://gitlab.com/schmiddi-on-mobile/flare/-/blob/0.22.7/CHANGELOG.md
---
 pkgs/by-name/fl/flare-signal/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flare-signal/package.nix b/pkgs/by-name/fl/flare-signal/package.nix
index 27821b5c67dd..2dfa9ffa355b 100644
--- a/pkgs/by-name/fl/flare-signal/package.nix
+++ b/pkgs/by-name/fl/flare-signal/package.nix
@@ -24,18 +24,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "flare";
-  version = "0.22.6";
+  version = "0.22.7";
 
   src = fetchFromGitLab {
     owner = "schmiddi-on-mobile";
     repo = "flare";
     tag = finalAttrs.version;
-    hash = "sha256-sZX5r0uyMor1GLGnRbCD640Nwx8WtV6WPHiUps2V4YM=";
+    hash = "sha256-ZPL75VZf5qClJ7QJ9zMdYIS+lYb9BQAUzLLdToUyoj4=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-wV91QvIeMOVp/hXysYkL4llWOvwOI1sDrxUdNWnNwMk=";
+    hash = "sha256-W5+4Ho2cGmnj0xNs+xfMHh3AVP+HS7RwyXS59nw0UMk=";
   };
 
   nativeBuildInputs = [
