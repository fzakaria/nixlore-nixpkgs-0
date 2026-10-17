From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fvm: 4.3.1 -> 4.3.2
Date: Sat, 17 Oct 2026 23:23:17 +0000
Message-ID: <575436.patch.9aa23577f9b9@nixpkgs.nixlore.dev>
In-Reply-To: <575436@nixpkgs.nixlore.dev>
References: <575436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575436/commits/9aa23577f9b9078cc72ce0e32e9cd5716f2f4d64
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fv/fvm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fv/fvm/package.nix b/pkgs/by-name/fv/fvm/package.nix
index 28cf5b6ab2e0..99d34d2e8e87 100644
--- a/pkgs/by-name/fv/fvm/package.nix
+++ b/pkgs/by-name/fv/fvm/package.nix
@@ -10,13 +10,13 @@
 
 buildDartApplication (finalAttrs: {
   pname = "fvm";
-  version = "4.3.1";
+  version = "4.3.2";
 
   src = fetchFromGitHub {
     owner = "conceptadev";
     repo = "fvm";
     tag = finalAttrs.version;
-    hash = "sha256-6NQbcPb8J/xUG289c/51Ck4Ms/ceXq50V0bbWq4iAeU=";
+    hash = "sha256-oFtqkCKRkhwDk6LJZNnYenwXE8tUlTASeinMVYg4G5A=";
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
