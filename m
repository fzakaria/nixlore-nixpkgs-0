From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] redo: 1.4 -> 1.5
Date: Thu, 04 Jun 2026 10:18:17 +0000
Message-ID: <527910.patch.f627991320bb@nixpkgs.nixlore.dev>
In-Reply-To: <527910@nixpkgs.nixlore.dev>
References: <527910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527910/commits/f627991320bb62940b819aa9aba762b17cea90bf
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/redo/package.nix b/pkgs/by-name/re/redo/package.nix
index 941f0fbd56aa..c47c0afb4500 100644
--- a/pkgs/by-name/re/redo/package.nix
+++ b/pkgs/by-name/re/redo/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation {
   pname = "redo";
-  version = "1.4";
+  version = "1.5";
 
   src = fetchFromGitHub {
     owner = "jdebp";
     repo = "redo";
-    rev = "91f5462339ef6373f9ac80902cfae2b614e2902b";
-    hash = "sha256-cA8UN4aQnJ8VyMW3mDOIPna4Ucw1kp8CirZTDhSoCpU=";
+    rev = "fb5088e1cc588134fd653809be038a4dbffe8f74";
+    hash = "sha256-QFdTpSF0IdqkBtL0SRmKS9OetEk2UNeJlotw8IwMx48=";
   };
 
   nativeBuildInputs = [
