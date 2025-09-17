From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] etlegacy-unwrapped: enable `strictDeps`
Date: Wed, 17 Sep 2025 15:03:16 +0000
Message-ID: <443766.patch.e55f687a9baf@nixpkgs.nixlore.dev>
In-Reply-To: <443766@nixpkgs.nixlore.dev>
References: <443766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443766/commits/e55f687a9baf59018e2c74e48f5fa5b38017c0c0
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/etlegacy-unwrapped/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/et/etlegacy-unwrapped/package.nix b/pkgs/by-name/et/etlegacy-unwrapped/package.nix
index b9e18dee9b2c..b28f07a8b819 100644
--- a/pkgs/by-name/et/etlegacy-unwrapped/package.nix
+++ b/pkgs/by-name/et/etlegacy-unwrapped/package.nix
@@ -46,8 +46,9 @@ stdenv.mkDerivation {
     hash = "sha256-hZwLYaYV0j3YwFi8KRr4DZV73L2yIwFJ3XqCyq6L7hE=";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
-    cjson
     cmake
     fakeGit
     git
@@ -56,6 +57,7 @@ stdenv.mkDerivation {
   ];
 
   buildInputs = [
+    cjson
     curl
     freetype
     glew
