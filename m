From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hydra: 0-unstable-2025-08-12 -> 0-unstable-2025-09-13
Date: Tue, 16 Sep 2025 16:25:08 +0000
Message-ID: <443497.patch.c86b92ccfbe1@nixpkgs.nixlore.dev>
In-Reply-To: <443497@nixpkgs.nixlore.dev>
References: <443497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443497/commits/c86b92ccfbe1931426f7e4cb12b7427af9e19590
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NixOS/hydra/compare/f7bda020c6144913f134ec616783e57817f7686f...274027eb504c7fe090e00c16fd94f4b832981095
(cherry picked from commit f198c6044b0d1d6a3fa156782609a0824109d678)
---
 pkgs/by-name/hy/hydra/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hy/hydra/package.nix b/pkgs/by-name/hy/hydra/package.nix
index 7639ae1f5118..fef2712f7dde 100644
--- a/pkgs/by-name/hy/hydra/package.nix
+++ b/pkgs/by-name/hy/hydra/package.nix
@@ -131,14 +131,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "hydra";
-  version = "0-unstable-2025-08-12";
+  version = "0-unstable-2025-09-13";
   # nixpkgs-update: no auto update
 
   src = fetchFromGitHub {
     owner = "NixOS";
     repo = "hydra";
-    rev = "f7bda020c6144913f134ec616783e57817f7686f";
-    hash = "sha256-5fHXCFSCe2XQoXjqk25AIQo/5aUfaORf9lIszQ9KTyU=";
+    rev = "274027eb504c7fe090e00c16fd94f4b832981095";
+    hash = "sha256-d2e+WCO5vNIgSd7bzm4JD5zU3gZ8mepXKCvt5NGv0Zw=";
   };
 
   outputs = [
