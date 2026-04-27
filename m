From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spectre-meltdown-checker: 26.21.0401891 -> 26.33.0420460
Date: Mon, 27 Apr 2026 22:20:33 +0000
Message-ID: <514230.patch.e1ca6b1d0d81@nixpkgs.nixlore.dev>
In-Reply-To: <514230@nixpkgs.nixlore.dev>
References: <514230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514230/commits/e1ca6b1d0d819b7802db887c2fd08f67ca34bd18
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/speed47/spectre-meltdown-checker/compare/v26.21.0401891...v26.33.0420460

Changelog: https://github.com/speed47/spectre-meltdown-checker/releases/tag/v26.33.0420460
---
 pkgs/by-name/sp/spectre-meltdown-checker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spectre-meltdown-checker/package.nix b/pkgs/by-name/sp/spectre-meltdown-checker/package.nix
index 2511fea120e1..7eaabdcf90e1 100644
--- a/pkgs/by-name/sp/spectre-meltdown-checker/package.nix
+++ b/pkgs/by-name/sp/spectre-meltdown-checker/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "spectre-meltdown-checker";
-  version = "26.21.0401891";
+  version = "26.33.0420460";
 
   src = fetchFromGitHub {
     owner = "speed47";
     repo = "spectre-meltdown-checker";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cIPM4SFP5NS2eE37fQNb+l6W7mTcmsE1viUEUF+E8SM=";
+    hash = "sha256-lydZqvX20QmulwTrsGnInTF1j6CmJw8DUFfAaq0R5l4=";
   };
 
   passthru.updateScript = gitUpdater { };
