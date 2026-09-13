From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/39] dart_frog_cli: remove redundant strictDeps / structuredAttrs
Date: Sun, 13 Sep 2026 16:10:56 +0000
Message-ID: <562933.patch.ca2b50b8a3cf@nixpkgs.nixlore.dev>
In-Reply-To: <562933@nixpkgs.nixlore.dev>
References: <562933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562933/commits/ca2b50b8a3cf4e196a33f9391e0a4b00946fb5d1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dart_frog_cli/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/da/dart_frog_cli/package.nix b/pkgs/by-name/da/dart_frog_cli/package.nix
index 8e34f206bf52..2a1700386d27 100644
--- a/pkgs/by-name/da/dart_frog_cli/package.nix
+++ b/pkgs/by-name/da/dart_frog_cli/package.nix
@@ -9,9 +9,6 @@ buildDartApplication (finalAttrs: {
   pname = "dart_frog_cli";
   version = "1.2.14";
 
-  __structuredAttrs = true;
-  strictDeps = true;
-
   src = fetchFromGitHub {
     owner = "dart-frog-dev";
     repo = "dart_frog";
