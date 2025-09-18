From: "Josh Buker" <git-commit@joshbuker.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proton-desktop 1.8.0 -> 1.9.0
Date: Thu, 18 Sep 2025 02:16:15 +0000
Message-ID: <443933.patch.2886e4ee65a6@nixpkgs.nixlore.dev>
In-Reply-To: <443933@nixpkgs.nixlore.dev>
References: <443933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443933/commits/2886e4ee65a642d4603ff7b8e01929f382292455
X-GitHub-Login: joshbuker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protonmail-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/protonmail-desktop/package.nix b/pkgs/by-name/pr/protonmail-desktop/package.nix
index 35a76591e9eb..5e1a54a3f730 100644
--- a/pkgs/by-name/pr/protonmail-desktop/package.nix
+++ b/pkgs/by-name/pr/protonmail-desktop/package.nix
@@ -9,7 +9,7 @@
 }:
 let
   mainProgram = "proton-mail";
-  version = "1.8.0";
+  version = "1.9.0";
 
 in
 stdenv.mkDerivation {
