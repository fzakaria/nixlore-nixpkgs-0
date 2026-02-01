From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.liblp: unset meta.platforms
Date: Sun, 01 Feb 2026 14:32:18 +0000
Message-ID: <485945.patch.33504cecbdbb@nixpkgs.nixlore.dev>
In-Reply-To: <485945@nixpkgs.nixlore.dev>
References: <485945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485945/commits/33504cecbdbbf5ceb583e1aaae63e7fbd9cfb464
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/development/python-modules/liblp/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/liblp/default.nix b/pkgs/development/python-modules/liblp/default.nix
index 74a5154e4aa2..6757194573e2 100644
--- a/pkgs/development/python-modules/liblp/default.nix
+++ b/pkgs/development/python-modules/liblp/default.nix
@@ -28,7 +28,6 @@ buildPythonPackage rec {
     description = "Android logical partitions library ported from C++ to Python";
     homepage = "https://github.com/sebaubuntu-python/liblp";
     license = lib.licenses.asl20;
-    platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ ungeskriptet ];
     mainProgram = "lpunpack";
   };
