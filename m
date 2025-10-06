From: "techknowlogick" <git@tklk.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boundary: 0.19.0 -> 0.20.0
Date: Mon, 06 Oct 2025 00:48:48 +0000
Message-ID: <448984.patch.acbc1fe81071@nixpkgs.nixlore.dev>
In-Reply-To: <448984@nixpkgs.nixlore.dev>
References: <448984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448984/commits/acbc1fe81071fcffe97fa4e595cfe84f3777495b
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boundary/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bo/boundary/package.nix b/pkgs/by-name/bo/boundary/package.nix
index 11e55fb718c3..73e66ddb632f 100644
--- a/pkgs/by-name/bo/boundary/package.nix
+++ b/pkgs/by-name/bo/boundary/package.nix
@@ -6,7 +6,7 @@
 
 stdenv.mkDerivation rec {
   pname = "boundary";
-  version = "0.19.0";
+  version = "0.20.0";
 
   src =
     let
@@ -19,10 +19,10 @@ stdenv.mkDerivation rec {
         aarch64-darwin = "darwin_arm64";
       };
       hash = selectSystem {
-        x86_64-linux = "sha256-tqgY0308n3F/ZYGhn3bAsHa4cBdFz0oGgSHI6y6J1LY=";
-        aarch64-linux = "sha256-vvc8rOpyOd91crZTQQofj3RixUuWHe7SbMM0BZDkdRw=";
-        x86_64-darwin = "sha256-wsI8hqULVN+W6zwQsXcWQHbxmocrijsl5eUJgUxLxf8=";
-        aarch64-darwin = "sha256-S0QXBBiO2qgSazjtwd1bWgL/6gJUimKYPv369L419UU=";
+        x86_64-linux = "sha256-QIP1044gbBg+8C5pEzPiwgGXgnCEs3+EEqOOldFdKYM=";
+        aarch64-linux = "sha256-qzQGDxwBb2J4/rRhw43neKgXp1wZpzPnutSbDUWPqUo=";
+        x86_64-darwin = "sha256-p+1Dwjba8mUKkueP412btDCO4af33p7/8/zsiuCueJA=";
+        aarch64-darwin = "sha256-g8CJTrN6yvhjzTUV/nJ8OhXR4msK55d4RhTghVezlAE=";
       };
     in
     fetchzip {
