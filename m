From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alejandra: 4.0.0 -> 4.1.0
Date: Sun, 18 Oct 2026 02:03:43 +0000
Message-ID: <575464.patch.cca021a37b10@nixpkgs.nixlore.dev>
In-Reply-To: <575464@nixpkgs.nixlore.dev>
References: <575464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575464/commits/cca021a37b10edf486aa53ef89c72001fccdf6d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alejandra/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/alejandra/package.nix b/pkgs/by-name/al/alejandra/package.nix
index efe130d73978..7a820937d447 100644
--- a/pkgs/by-name/al/alejandra/package.nix
+++ b/pkgs/by-name/al/alejandra/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "alejandra";
-  version = "4.0.0";
+  version = "4.1.0";
 
   src = fetchFromGitHub {
     owner = "kamadorueda";
     repo = "alejandra";
     tag = finalAttrs.version;
-    hash = "sha256-Oi1n2ncF4/AWeY6X55o2FddIRICokbciqFYK64XorYk=";
+    hash = "sha256-7NLiwk8LB7U9qWrSyz+VqBbGLDuzskw7g52PSwk0kL8=";
   };
 
-  cargoHash = "sha256-IX4xp8llB7USpS/SSQ9L8+17hQk5nkXFP8NgFKVLqKU=";
+  cargoHash = "sha256-2zl5Qcunm50Gbt1cZPk9h293jMj8E3U9h+gVhmA4YPc=";
 
   passthru.tests = {
     version = testers.testVersion { package = alejandra; };
