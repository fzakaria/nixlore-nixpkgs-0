From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alejandra: 4.1.0 -> 5.0.0
Date: Fri, 11 Dec 2026 02:11:33 +0000
Message-ID: <600589.patch.17a0481d51ee@nixpkgs.nixlore.dev>
In-Reply-To: <600589@nixpkgs.nixlore.dev>
References: <600589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600589/commits/17a0481d51ee6ab025ff6ac5d8b5944dee6d695e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alejandra/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/alejandra/package.nix b/pkgs/by-name/al/alejandra/package.nix
index 7a820937d447..17786df9587c 100644
--- a/pkgs/by-name/al/alejandra/package.nix
+++ b/pkgs/by-name/al/alejandra/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "alejandra";
-  version = "4.1.0";
+  version = "5.0.0";
 
   src = fetchFromGitHub {
     owner = "kamadorueda";
     repo = "alejandra";
     tag = finalAttrs.version;
-    hash = "sha256-7NLiwk8LB7U9qWrSyz+VqBbGLDuzskw7g52PSwk0kL8=";
+    hash = "sha256-GKZA9Sa4/toSoecdqJnW44xiT7TeE7yX15d65FyM8tE=";
   };
 
-  cargoHash = "sha256-2zl5Qcunm50Gbt1cZPk9h293jMj8E3U9h+gVhmA4YPc=";
+  cargoHash = "sha256-4K39gE+mam2nrdwQAJi82E9h6oV1MNsnejNFTJJfU1w=";
 
   passthru.tests = {
     version = testers.testVersion { package = alejandra; };
