From: "James Brink" <brink.james@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nxv: 0.6.0 -> 0.6.1
Date: Tue, 28 Jul 2026 15:46:52 +0000
Message-ID: <546738.patch.432bf1a0461d@nixpkgs.nixlore.dev>
In-Reply-To: <546738@nixpkgs.nixlore.dev>
References: <546738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546738/commits/432bf1a0461d61ebc29af89024334528b08662f0
X-GitHub-Login: jamesbrink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/utensils/nxv/compare/v0.6.0...v0.6.1
Changelog: https://github.com/utensils/nxv/blob/v0.6.1/CHANGELOG.md

Assisted-by: Claude Code (Claude Fable 5)
---
 pkgs/by-name/nx/nxv/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nx/nxv/package.nix b/pkgs/by-name/nx/nxv/package.nix
index af4ed4d0ad6e..d7eeeb03e416 100644
--- a/pkgs/by-name/nx/nxv/package.nix
+++ b/pkgs/by-name/nx/nxv/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nxv";
-  version = "0.6.0";
+  version = "0.6.1";
 
   src = fetchFromGitHub {
     owner = "utensils";
     repo = "nxv";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ym30QiImry+3Io933SFQw5q6Lyl5p8nuidQhrXHSv54=";
+    hash = "sha256-2B3J+jrZZUF1CE/chdSXNO6IAuruXfRUd6pG8dyWjpQ=";
   };
 
-  cargoHash = "sha256-syAlYsXPxMUIyPNankujiVD3lXaAgGmr5v585ysxIWI=";
+  cargoHash = "sha256-1WiG2jIVPf0ess3oLbpPvaYSRzvwEJDe9BKaEWWptGE=";
 
   # Tests use mockito which needs to bind to localhost
   __darwinAllowLocalNetworking = true;
