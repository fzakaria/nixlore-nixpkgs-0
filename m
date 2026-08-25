From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] captive-browser: 0-unstable-2025-11-05 -> 1.0.0
Date: Tue, 25 Aug 2026 16:19:03 +0000
Message-ID: <556444.patch.c4d4b2ebea22@nixpkgs.nixlore.dev>
In-Reply-To: <556444@nixpkgs.nixlore.dev>
References: <556444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556444/commits/c4d4b2ebea2261bad2189344696c196bb9769af1
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/captive-browser/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/captive-browser/package.nix b/pkgs/by-name/ca/captive-browser/package.nix
index 927a560c78ea..3f584accbd93 100644
--- a/pkgs/by-name/ca/captive-browser/package.nix
+++ b/pkgs/by-name/ca/captive-browser/package.nix
@@ -6,7 +6,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "captive-browser";
-  version = "0-unstable-2025-11-05";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "pacoorozco";
