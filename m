From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] python314Packages.rst2ansi: fix version date
Date: Fri, 07 Aug 2026 01:26:23 +0000
Message-ID: <550063.patch.2ccce8ac84d6@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/2ccce8ac84d63ab4e089ef9d65aa44b52f155fb8
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Snaipe/python-rst2ansi/commit/3728e16f8b8b1dc338e5df90ba2c4a93ee054b3f was made at 2026-01-07
---
 pkgs/development/python-modules/rst2ansi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/rst2ansi/default.nix b/pkgs/development/python-modules/rst2ansi/default.nix
index f5e3fd63d1fb..8a31337348a8 100644
--- a/pkgs/development/python-modules/rst2ansi/default.nix
+++ b/pkgs/development/python-modules/rst2ansi/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage {
   pname = "rst2ansi";
-  version = "0.1.5-unstable-2025-02-12";
+  version = "0.1.5-unstable-2026-01-07";
   format = "setuptools";
 
   src = fetchFromGitHub {
