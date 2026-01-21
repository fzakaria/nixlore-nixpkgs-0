From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libargon2: add dev output
Date: Wed, 21 Jan 2026 11:27:28 +0000
Message-ID: <482253.patch.2c79e3e253f4@nixpkgs.nixlore.dev>
In-Reply-To: <482253@nixpkgs.nixlore.dev>
References: <482253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482253/commits/2c79e3e253f491a86761fdb6f52b5a9081ee5007
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libargon2/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/libargon2/package.nix b/pkgs/by-name/li/libargon2/package.nix
index 4957b47bab50..a129f9f29991 100644
--- a/pkgs/by-name/li/libargon2/package.nix
+++ b/pkgs/by-name/li/libargon2/package.nix
@@ -41,6 +41,11 @@ stdenv.mkDerivation rec {
     "LINKED_LIB_EXT="
   ];
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   meta = {
     description = "Key derivation function that was selected as the winner of the Password Hashing Competition in July 2015";
     longDescription = ''
