From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spectre-meltdown-checker: 26.36.0602723 -> 26.36.0913490
Date: Sun, 25 Oct 2026 16:38:16 +0000
Message-ID: <578884.patch.69e03c6d0186@nixpkgs.nixlore.dev>
In-Reply-To: <578884@nixpkgs.nixlore.dev>
References: <578884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578884/commits/69e03c6d01867449ac2048524f045ebe6048700e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/speed47/spectre-meltdown-checker/compare/v26.36.0602723...v26.36.0913490

Changelog: https://github.com/speed47/spectre-meltdown-checker/releases/tag/v26.36.0913490
---
 pkgs/by-name/sp/spectre-meltdown-checker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spectre-meltdown-checker/package.nix b/pkgs/by-name/sp/spectre-meltdown-checker/package.nix
index 599a945f220b..89436c5d092c 100644
--- a/pkgs/by-name/sp/spectre-meltdown-checker/package.nix
+++ b/pkgs/by-name/sp/spectre-meltdown-checker/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "spectre-meltdown-checker";
-  version = "26.36.0602723";
+  version = "26.36.0913490";
 
   src = fetchFromGitHub {
     owner = "speed47";
     repo = "spectre-meltdown-checker";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UPpArgFbz2nce63fS6AScitHeL8/XlA0aInyeRxN9ZM=";
+    hash = "sha256-y0hbqLgq3rCehj1fOqxCcMUsEHNlO/kRNoFENOSH8b0=";
   };
 
   passthru.updateScript = gitUpdater { };
