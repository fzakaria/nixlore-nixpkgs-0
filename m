From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exploitdb: 2026-10-01 -> 2026-10-02
Date: Sun, 11 Oct 2026 11:10:43 +0000
Message-ID: <572772.patch.7c36d636652c@nixpkgs.nixlore.dev>
In-Reply-To: <572772@nixpkgs.nixlore.dev>
References: <572772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572772/commits/7c36d636652c3e290f6e51a2de7d4ec9b6dc6714
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/exploit-database/exploitdb/-/compare/2026-10-01...2026-10-02
---
 pkgs/by-name/ex/exploitdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exploitdb/package.nix b/pkgs/by-name/ex/exploitdb/package.nix
index db587ad73c74..743b6e912f30 100644
--- a/pkgs/by-name/ex/exploitdb/package.nix
+++ b/pkgs/by-name/ex/exploitdb/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "exploitdb";
-  version = "2026-10-01";
+  version = "2026-10-02";
 
   src = fetchFromGitLab {
     owner = "exploit-database";
     repo = "exploitdb";
     tag = finalAttrs.version;
-    hash = "sha256-Be46QtC/ovgrLNmsnCotsTKFhNDCWgwkJhcmaunzZiU=";
+    hash = "sha256-TJ0rKGnKoVP4sXO1xyhYtGYKGlrHbcwwIVAsLvSJ8v0=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
