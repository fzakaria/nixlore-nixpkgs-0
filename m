From: "6543" <6543@obermui.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] batmon: 0.2.0 -> 1.0.0
Date: Mon, 16 Nov 2026 21:26:09 +0000
Message-ID: <589182.patch.7e04b313b62b@nixpkgs.nixlore.dev>
In-Reply-To: <589182@nixpkgs.nixlore.dev>
References: <589182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589182/commits/7e04b313b62b212718b84880843cc710415d78dc
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/batmon/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/batmon/package.nix b/pkgs/by-name/ba/batmon/package.nix
index 3a4c0b8de02b..8d5f544f4893 100644
--- a/pkgs/by-name/ba/batmon/package.nix
+++ b/pkgs/by-name/ba/batmon/package.nix
@@ -6,16 +6,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "batmon";
-  version = "0.2.0";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "6543";
     repo = "batmon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3k788ckEkHi4jlSzKCebFyLJJ+UtkMERuvHInkXvSyQ=";
+    hash = "sha256-rmZ5mgZXLtX+Mx/1wC30pyVcZZK2UUQYbjHvGhMsJKk=";
   };
 
-  cargoHash = "sha256-F0lC7ELvuRCnvTWrtTEedb9j8SF2Al6XXx0PJqa7E98=";
+  cargoHash = "sha256-cpvlMPykWQblLLzQq8+GxC3l5bzz/f4lqcJvBYv5hsc=";
 
   meta = {
     description = "Interactive batteries viewer";
