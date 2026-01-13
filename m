From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] ghost: 8.0.0 -> 8.0.0-unstable-2025-11-01
Date: Tue, 13 Jan 2026 18:18:41 +0000
Message-ID: <479770.patch.f141c99e2b7c@nixpkgs.nixlore.dev>
In-Reply-To: <479770@nixpkgs.nixlore.dev>
References: <479770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479770/commits/f141c99e2b7c5246772e80e84dc674ac8aecb3b9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghost/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gh/ghost/package.nix b/pkgs/by-name/gh/ghost/package.nix
index daa9b6be9fd1..459194c3816b 100644
--- a/pkgs/by-name/gh/ghost/package.nix
+++ b/pkgs/by-name/gh/ghost/package.nix
@@ -20,6 +20,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   dependencies = with python3.pkgs; [
     adb-shell
+    badges
+    colorscript
+    pex-entysec
   ];
 
   # Project has no tests
