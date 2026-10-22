From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exploitdb: 2026-10-02 -> 2026-10-22
Date: Thu, 22 Oct 2026 11:07:30 +0000
Message-ID: <577281.patch.1fe288fced06@nixpkgs.nixlore.dev>
In-Reply-To: <577281@nixpkgs.nixlore.dev>
References: <577281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577281/commits/1fe288fced066923b0805b6706c342d5ce74e614
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/exploit-database/exploitdb/-/compare/2026-10-02...2026-10-22
---
 pkgs/by-name/ex/exploitdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exploitdb/package.nix b/pkgs/by-name/ex/exploitdb/package.nix
index 743b6e912f30..0d1d02f94035 100644
--- a/pkgs/by-name/ex/exploitdb/package.nix
+++ b/pkgs/by-name/ex/exploitdb/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "exploitdb";
-  version = "2026-10-02";
+  version = "2026-10-22";
 
   src = fetchFromGitLab {
     owner = "exploit-database";
     repo = "exploitdb";
     tag = finalAttrs.version;
-    hash = "sha256-TJ0rKGnKoVP4sXO1xyhYtGYKGlrHbcwwIVAsLvSJ8v0=";
+    hash = "sha256-06YfOzJmGu66PNku1Mn9EcEqP5sJLnzL0a047vk6ijc=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
