From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rura: 1.13.0 -> 1.14.0
Date: Fri, 13 Nov 2026 22:54:33 +0000
Message-ID: <587877.patch.2a3628650a5c@nixpkgs.nixlore.dev>
In-Reply-To: <587877@nixpkgs.nixlore.dev>
References: <587877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587877/commits/2a3628650a5ca3bfa01e18e50cf0585f645236e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rura/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rura/package.nix b/pkgs/by-name/ru/rura/package.nix
index d41f06964c61..c9d022a058d5 100644
--- a/pkgs/by-name/ru/rura/package.nix
+++ b/pkgs/by-name/ru/rura/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rura";
-  version = "1.13.0";
+  version = "1.14.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "tlipinski";
     repo = "rura";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4uq2lD0fMGpWTFlhtIU4Q73Hg/gyg0ClIa3UOJgSps4=";
+    hash = "sha256-TL4YY/5Z74PC9P4dU44xuC2KLAddk3e/Z9xX9iAdTo0=";
   };
 
-  cargoHash = "sha256-1ZzaJVjDoDwtq4koabwq1/p2TRUBdob7IvG6UBqrZzk=";
+  cargoHash = "sha256-XnDQpGwEF6vg0hC06bh6zuKBKsMgPBY2CIgVwvs4mP0=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
