From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] homesick: set version
Date: Wed, 11 Feb 2026 22:43:50 +0000
Message-ID: <489568.patch.a45c8bca6bd7@nixpkgs.nixlore.dev>
In-Reply-To: <489568@nixpkgs.nixlore.dev>
References: <489568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489568/commits/a45c8bca6bd77d6f1e29e4ab3169372d5b90e48b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/homesick/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ho/homesick/package.nix b/pkgs/by-name/ho/homesick/package.nix
index 2af627ba9b20..2fdb2ab72ebb 100644
--- a/pkgs/by-name/ho/homesick/package.nix
+++ b/pkgs/by-name/ho/homesick/package.nix
@@ -6,6 +6,7 @@
 }:
 bundlerEnv {
   pname = "homesick";
+  version = "1.1.6";
 
   gemdir = ./.;
 
