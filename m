From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diskwatch: 0.7.0 -> 0.7.1
Date: Mon, 02 Nov 2026 12:04:37 +0000
Message-ID: <582206.patch.ceaf3fb61768@nixpkgs.nixlore.dev>
In-Reply-To: <582206@nixpkgs.nixlore.dev>
References: <582206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582206/commits/ceaf3fb6176813e3b7adf74b53d7dc2a2fabdc96
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/matthart1983/diskwatch/compare/v0.7.0...v0.7.1

Changelog: https://github.com/matthart1983/diskwatch/releases/tag/v0.7.1
---
 pkgs/by-name/di/diskwatch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/diskwatch/package.nix b/pkgs/by-name/di/diskwatch/package.nix
index b8a8daf22504..bb428987d4c0 100644
--- a/pkgs/by-name/di/diskwatch/package.nix
+++ b/pkgs/by-name/di/diskwatch/package.nix
@@ -11,18 +11,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "diskwatch";
-  version = "0.7.0";
+  version = "0.7.1";
 
   src = fetchFromGitHub {
     owner = "matthart1983";
     repo = "diskwatch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-crwyOaCeL54OCkMFUU+gyaDdNnuJg+ctaurlVSDxFLk=";
+    hash = "sha256-VhbD1NkJhT5LevzNTTFwKSslqwLc2zsT60/cZpYaX/k=";
   };
 
   __structuredAttrs = true;
 
-  cargoHash = "sha256-5GyClcoHnMJB6Vn6gEOsZ90MrVchkm39pUdvDm/9cds=";
+  cargoHash = "sha256-5HCJblaylsjV64E2TVuO3WOvIXzSjmbta/soS4kO0oE=";
 
   nativeCheckInputs = [ versionCheckHook ];
 
