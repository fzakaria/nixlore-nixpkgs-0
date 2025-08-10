From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] zipline: 4.2.0 -> 4.2.1
Date: Sun, 10 Aug 2025 11:52:37 +0000
Message-ID: <432504.patch.b21d366875a9@nixpkgs.nixlore.dev>
In-Reply-To: <432504@nixpkgs.nixlore.dev>
References: <432504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432504/commits/b21d366875a987f0753ab19f48385a566c1203ea
X-GitHub-Login: Sean-on-Git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/diced/zipline/releases/tag/v4.2.1
Diff: https://github.com/diced/zipline/compare/v4.2.0...v4.2.1
(cherry picked from commit 6087625ade5740b32785d3467332a5d93a64de64)
---
 pkgs/by-name/zi/zipline/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zi/zipline/package.nix b/pkgs/by-name/zi/zipline/package.nix
index c0228fd13e14..da66d9b9bc8f 100644
--- a/pkgs/by-name/zi/zipline/package.nix
+++ b/pkgs/by-name/zi/zipline/package.nix
@@ -32,13 +32,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zipline";
-  version = "4.2.0";
+  version = "4.2.1";
 
   src = fetchFromGitHub {
     owner = "diced";
     repo = "zipline";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zm2xNhWghg/Pa9LhLzV+AG/tfiSjAiSnGs8OMnC0Tpw=";
+    hash = "sha256-tNI+iiutziSfymNwEJEcR74E9/t817LOIE517hmNy9I=";
   };
 
   pnpmDeps = pnpm_10.fetchDeps {
