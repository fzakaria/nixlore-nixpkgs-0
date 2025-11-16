From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openapi-down-convert: 0.14.1 -> 0.14.2
Date: Sun, 16 Nov 2025 20:20:32 +0000
Message-ID: <462359.patch.00d60939f6cb@nixpkgs.nixlore.dev>
In-Reply-To: <462359@nixpkgs.nixlore.dev>
References: <462359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462359/commits/00d60939f6cb40f23f3f0a68674f045445380724
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openapi-down-convert/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openapi-down-convert/package.nix b/pkgs/by-name/op/openapi-down-convert/package.nix
index 77d0cb66e054..03ef6be0ed82 100644
--- a/pkgs/by-name/op/openapi-down-convert/package.nix
+++ b/pkgs/by-name/op/openapi-down-convert/package.nix
@@ -9,16 +9,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "openapi-down-convert";
-  version = "0.14.1";
+  version = "0.14.2";
 
   src = fetchFromGitHub {
     owner = "apiture";
     repo = "openapi-down-convert";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8csxj2HfOb9agDmwNmksNaiQhRd+3D1tf0vWU2w+XWw=";
+    hash = "sha256-auHZ6xfsOhGetzH4sSsZy+EC9eM06GKMww0h9iN8Heo=";
   };
 
-  npmDepsHash = "sha256-5VgFAiphahDKz3ZhzNEdQOFxvhvDy+S/qOClqBgMzSg=";
+  npmDepsHash = "sha256-gVRHp28NhremVit34nngq0KvDn16m0xJIyUooiD7MtU=";
 
   postInstall = ''
     find $out/lib -type f \( -name '*.ts' \) -delete
