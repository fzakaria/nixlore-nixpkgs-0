From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] spirv-llvm-translator: 22.1.3 -> 22.1.7
Date: Mon, 19 Oct 2026 12:33:01 +0000
Message-ID: <575982.patch.c218724fd3f1@nixpkgs.nixlore.dev>
In-Reply-To: <575982@nixpkgs.nixlore.dev>
References: <575982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575982/commits/c218724fd3f1acf7aecc79cc4fd4bf1e0c9543e5
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spirv-llvm-translator/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spirv-llvm-translator/package.nix b/pkgs/by-name/sp/spirv-llvm-translator/package.nix
index 4fa49a4db564..2237f4bc42e0 100644
--- a/pkgs/by-name/sp/spirv-llvm-translator/package.nix
+++ b/pkgs/by-name/sp/spirv-llvm-translator/package.nix
@@ -17,9 +17,9 @@ let
 
   versions = {
     "22" = rec {
-      version = "22.1.3";
+      version = "22.1.7";
       rev = "v${version}";
-      hash = "sha256-u/OytBH9LgAyGF9PX+5lmAbGPQ7iVv52w8mwQ+6fi/s=";
+      hash = "sha256-3yOvvT7cJ4Smz3aOJH6kh7CmfMNWaBAz6qxPnRA7zlE=";
     };
     "21" = rec {
       version = "21.1.0";
