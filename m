From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftpm2nix: set pname and version instead of name
Date: Tue, 11 Aug 2026 08:18:13 +0000
Message-ID: <551392.patch.a1f31f4a776f@nixpkgs.nixlore.dev>
In-Reply-To: <551392@nixpkgs.nixlore.dev>
References: <551392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551392/commits/a1f31f4a776f21f7dc9888847e77c12b040dfea6
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/swift/swiftpm2nix/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/swift/swiftpm2nix/default.nix b/pkgs/development/compilers/swift/swiftpm2nix/default.nix
index 208067014730..bd3ca2a96cc2 100644
--- a/pkgs/development/compilers/swift/swiftpm2nix/default.nix
+++ b/pkgs/development/compilers/swift/swiftpm2nix/default.nix
@@ -8,7 +8,8 @@
 }:
 
 stdenv.mkDerivation {
-  name = "swiftpm2nix";
+  pname = "swiftpm2nix";
+  version = "0";
 
   nativeBuildInputs = [ makeWrapper ];
 
