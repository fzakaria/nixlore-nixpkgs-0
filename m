From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lexbor: 3.0.0-unstable-2026-05-26 -> 3.0.0-unstable-2026-07-15
Date: Fri, 17 Jul 2026 22:00:35 +0000
Message-ID: <543070.patch.c438dab486b9@nixpkgs.nixlore.dev>
In-Reply-To: <543070@nixpkgs.nixlore.dev>
References: <543070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543070/commits/c438dab486b9bf2d3e5a769510e597afa19efa87
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lexbor/lexbor/compare/393e96313aed03c1d83f441479fc7507b9db9804...de1d07a7765aad37090cc36f7fac3bb59e21467d

Changelog: https://github.com/lexbor/lexbor/blob/de1d07a7765aad37090cc36f7fac3bb59e21467d/CHANGELOG.md
---
 pkgs/by-name/le/lexbor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/lexbor/package.nix b/pkgs/by-name/le/lexbor/package.nix
index 46c661507a37..ca2e6fb9fdd1 100644
--- a/pkgs/by-name/le/lexbor/package.nix
+++ b/pkgs/by-name/le/lexbor/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lexbor";
-  version = "3.0.0-unstable-2026-05-26";
+  version = "3.0.0-unstable-2026-07-15";
 
   src = fetchFromGitHub {
     owner = "lexbor";
     repo = "lexbor";
-    rev = "393e96313aed03c1d83f441479fc7507b9db9804";
-    hash = "sha256-k/5JtruXdIHZZ/7Mg66yydslpxNxXKSmlaCNcRf/bXE='";
+    rev = "de1d07a7765aad37090cc36f7fac3bb59e21467d";
+    hash = "sha256-e8NcTvLCbyCLeGdmmZBM4fmTirWYrQ/46nNqAjAnDzM=";
   };
 
   nativeBuildInputs = [
