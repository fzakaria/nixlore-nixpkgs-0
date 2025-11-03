From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qutebrowser: 3.6.0 -> 3.6.1
Date: Mon, 03 Nov 2025 18:05:43 +0000
Message-ID: <458174.patch.ff56ea805a10@nixpkgs.nixlore.dev>
In-Reply-To: <458174@nixpkgs.nixlore.dev>
References: <458174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458174/commits/ff56ea805a10288466dc5fc4e37747dada17f0b1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/qutebrowser/qutebrowser/compare/v3.6.0...v3.6.1

Changelog: https://github.com/qutebrowser/qutebrowser/blob/v3.6.1/doc/changelog.asciidoc
---
 pkgs/by-name/qu/qutebrowser/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/qutebrowser/package.nix b/pkgs/by-name/qu/qutebrowser/package.nix
index a6b143f65a2a..9d364f64eba3 100644
--- a/pkgs/by-name/qu/qutebrowser/package.nix
+++ b/pkgs/by-name/qu/qutebrowser/package.nix
@@ -34,7 +34,7 @@ let
       stripRoot = false;
     };
 
-  version = "3.6.0";
+  version = "3.6.1";
 in
 
 python3.pkgs.buildPythonApplication {
@@ -44,7 +44,7 @@ python3.pkgs.buildPythonApplication {
 
   src = fetchurl {
     url = "https://github.com/qutebrowser/qutebrowser/releases/download/v${version}/qutebrowser-${version}.tar.gz";
-    hash = "sha256-XBtRjAiBvSMRFwdW1RZK2ZQnxwhzdjfK5O6SZrHUZ7w=";
+    hash = "sha256-9b31UPJzmsGCXmCAIb+8XMEjKnvFIEO0MozWluHYbZA=";
   };
 
   # Needs tox
