From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swift: set meta.mainProgram
Date: Sun, 17 May 2026 07:49:26 +0000
Message-ID: <521185.patch.3885fcb8f874@nixpkgs.nixlore.dev>
In-Reply-To: <521185@nixpkgs.nixlore.dev>
References: <521185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521185/commits/3885fcb8f87403d2c9a6240c35d3b2b4d4627d8b
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/swift/compiler/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
index 2f6fa2a9450f..b1d7c9170e2a 100644
--- a/pkgs/development/compilers/swift/compiler/default.nix
+++ b/pkgs/development/compilers/swift/compiler/default.nix
@@ -823,5 +823,6 @@ stdenv.mkDerivation {
     # Swift doesn't support 32-bit Linux, unknown on other platforms.
     badPlatforms = lib.platforms.i686;
     timeout = 86400; # 24 hours.
+    mainProgram = "swiftc";
   };
 }
