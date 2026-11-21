From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pure-magic-rs: 0.6.0 -> 0.6.2
Date: Sat, 21 Nov 2026 09:37:01 +0000
Message-ID: <591224.patch.edefcdde705f@nixpkgs.nixlore.dev>
In-Reply-To: <591224@nixpkgs.nixlore.dev>
References: <591224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591224/commits/edefcdde705f25b2afd463847bf1a523bdb6034a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/qjerome/magic-rs/compare/pure-magic-rs-v0.6.0...pure-magic-rs-v0.6.2
---
 pkgs/development/python-modules/pure-magic-rs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pure-magic-rs/default.nix b/pkgs/development/python-modules/pure-magic-rs/default.nix
index 1c1773a05ab9..8f082e8cc80b 100644
--- a/pkgs/development/python-modules/pure-magic-rs/default.nix
+++ b/pkgs/development/python-modules/pure-magic-rs/default.nix
@@ -8,19 +8,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pure-magic-rs";
-  version = "0.6.0";
+  version = "0.6.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "qjerome";
     repo = "magic-rs";
     tag = "pure-magic-rs-v${finalAttrs.version}";
-    hash = "sha256-l8+mbMvX1Od/A2O0e4oaknCT48ON9juSPkkrY8Hu0B0=";
+    hash = "sha256-4U1utVYq+A7A7oniA9mewV1hCzB6sCIXlTID5N5C62s=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-Tpj3mNH6QtnOy8fHoW+ckwEzfyxE4Q/5qESl1DAAAOE=";
+    hash = "sha256-q5igPjOE/gsGH/f0Id5jUp3wezZ8eIhawvsq58OjrQU=";
   };
 
   buildAndTestSubdir = "python";
