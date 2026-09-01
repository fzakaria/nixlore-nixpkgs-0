From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] degit: 3.9.0 -> 3.10.0
Date: Tue, 01 Sep 2026 19:20:26 +0000
Message-ID: <558892.patch.88a3ed42e836@nixpkgs.nixlore.dev>
In-Reply-To: <558892@nixpkgs.nixlore.dev>
References: <558892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558892/commits/88a3ed42e836002ff6b5ecd501f517fe0fdbae33
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Rich-Harris/degit/compare/v3.9.0...v3.10.0

Changelog: https://github.com/Rich-Harris/degit/blob/v3.10.0/docs/CHANGELOG.md
---
 pkgs/by-name/de/degit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/degit/package.nix b/pkgs/by-name/de/degit/package.nix
index 7e1cdd060077..fd5a820f4ac6 100644
--- a/pkgs/by-name/de/degit/package.nix
+++ b/pkgs/by-name/de/degit/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "degit";
-  version = "3.9.0";
+  version = "3.10.0";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Rich-Harris";
     repo = "degit";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-IbFBAWD7Ci10BkZx5PcPOmg4Ur7Mm4YaRnqKvWILDlY=";
+    hash = "sha256-Oilw6PWxWTBTcTFeMAfLUsixMmZtJ6S3cjR/if0uCtc=";
   };
 
   nativeBuildInputs = [
