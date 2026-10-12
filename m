From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crack-hash: 1.1.0-unstable-2025-12-31 -> 1.2.0
Date: Mon, 12 Oct 2026 08:40:45 +0000
Message-ID: <573110.patch.03f34f99b19f@nixpkgs.nixlore.dev>
In-Reply-To: <573110@nixpkgs.nixlore.dev>
References: <573110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573110/commits/03f34f99b19f15d2eba7579c6acec3371ea1f11c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kOaDT/crack-hash/compare/v1.1.0-unstable-2025-12-31...v1.2.0
---
 pkgs/by-name/cr/crack-hash/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/cr/crack-hash/package.nix b/pkgs/by-name/cr/crack-hash/package.nix
index d679acbe52e8..03b5dec62e45 100644
--- a/pkgs/by-name/cr/crack-hash/package.nix
+++ b/pkgs/by-name/cr/crack-hash/package.nix
@@ -8,18 +8,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "crack-hash";
-  version = "1.1.0-unstable-2025-12-31";
+  version = "1.2.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "kOaDT";
     repo = "crack-hash";
-    # https://github.com/kOaDT/crack-hash/issues/2
-    rev = "887bedec144b59488b93dbe33a6f781f83360ea7";
-    hash = "sha256-h2NEuyEX5JEpSmtT7Pn/TJkKeMx+dupLQo4iLHcw3AY=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TfGjv/WDqqKHGp1EXa9416YhnItoOd2bLY/V5BdXqfA=";
   };
 
-  cargoHash = "sha256-mD/3pWY8jf8QCgtYYtPxyVD6SheYi76tNhoJ4uyJ0WU=";
+  cargoHash = "sha256-Duv1179DFPS066pd/l6Y2FYN+aLz8jYHDObAlBqlaKw=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
@@ -30,8 +29,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Hash cracking tool";
     homepage = "https://github.com/kOaDT/crack-hash";
-    # https://github.com/kOaDT/crack-hash/issues/1
-    license = lib.licenses.unfree;
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "crack-hash";
   };
