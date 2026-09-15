From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unordered_dense: 4.11.0 -> 5.3.3
Date: Tue, 15 Sep 2026 04:56:54 +0000
Message-ID: <563436.patch.17b48b9ac077@nixpkgs.nixlore.dev>
In-Reply-To: <563436@nixpkgs.nixlore.dev>
References: <563436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563436/commits/17b48b9ac077a5072e46b7aa8d99cf00405945c3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unordered_dense/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unordered_dense/package.nix b/pkgs/by-name/un/unordered_dense/package.nix
index 7c77c9ba4e19..ba5815cd2d1b 100644
--- a/pkgs/by-name/un/unordered_dense/package.nix
+++ b/pkgs/by-name/un/unordered_dense/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "unordered_dense";
-  version = "4.11.0";
+  version = "5.3.3";
 
   src = fetchFromGitHub {
     owner = "martinus";
     repo = "unordered_dense";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lGAiocZ5fi5NmLESPtaQh7cGIaVKtxi6ABm5gl8CbCU=";
+    hash = "sha256-2TLN+HXUmqbBlNhvCpdeU4XdWjoz0++A5WjwVCTKZc4=";
   };
 
   nativeBuildInputs = [ cmake ];
