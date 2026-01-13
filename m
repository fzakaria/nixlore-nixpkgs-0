From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tsgolint: 0.10.1 -> 0.11.0
Date: Tue, 13 Jan 2026 16:41:49 +0000
Message-ID: <479740.patch.a4b75975a86c@nixpkgs.nixlore.dev>
In-Reply-To: <479740@nixpkgs.nixlore.dev>
References: <479740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479740/commits/a4b75975a86c5e593c53587b03939364b7f5ad76
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/oxc-project/tsgolint/releases/tag/v0.11.0
Diff: https://github.com/oxc-project/tsgolint/compare/v0.10.1...v0.11.0
---
 pkgs/by-name/ts/tsgolint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ts/tsgolint/package.nix b/pkgs/by-name/ts/tsgolint/package.nix
index 1adb8648047e..cc4a516742fa 100644
--- a/pkgs/by-name/ts/tsgolint/package.nix
+++ b/pkgs/by-name/ts/tsgolint/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "tsgolint";
-  version = "0.10.1";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "oxc-project";
     repo = "tsgolint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6cDQjYVNfujIh3s+9pNCfqUEtfdvgx66oZoENqpJ7jE=";
+    hash = "sha256-AVyZ/2jjAq9rqLvvzaiZrSYwhGoc/stADvrnh7hCwNk=";
     fetchSubmodules = true;
   };
 
