From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/22] python3Packages.pluginbase: remove changelog
Date: Sun, 03 May 2026 19:00:22 +0000
Message-ID: <516195.patch.3586fe53d546@nixpkgs.nixlore.dev>
In-Reply-To: <516195@nixpkgs.nixlore.dev>
References: <516195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516195/commits/3586fe53d546394bf2c69d99cf8006788c7897c1
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the only entry in release notes was for 1.0.0
---
 pkgs/development/python-modules/pluginbase/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/pluginbase/default.nix b/pkgs/development/python-modules/pluginbase/default.nix
index eb318545012f..bebda0eeb7f0 100644
--- a/pkgs/development/python-modules/pluginbase/default.nix
+++ b/pkgs/development/python-modules/pluginbase/default.nix
@@ -25,7 +25,6 @@ buildPythonPackage rec {
   meta = {
     description = "Support library for building plugins systems in Python";
     homepage = "https://github.com/mitsuhiko/pluginbase";
-    changelog = "https://github.com/mitsuhiko/pluginbase/releases/tag/${version}";
     license = lib.licenses.bsd3;
     maintainers = [ ];
   };
