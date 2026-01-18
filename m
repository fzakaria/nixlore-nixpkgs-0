From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.grpclib: drop myself as maintainer
Date: Sun, 18 Jan 2026 14:08:52 +0000
Message-ID: <481320.patch.a12e181af415@nixpkgs.nixlore.dev>
In-Reply-To: <481320@nixpkgs.nixlore.dev>
References: <481320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481320/commits/a12e181af415b260853c58ece1f8c3fe81f940fb
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/grpclib/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/grpclib/default.nix b/pkgs/development/python-modules/grpclib/default.nix
index fcf657b3a6b5..58802844660c 100644
--- a/pkgs/development/python-modules/grpclib/default.nix
+++ b/pkgs/development/python-modules/grpclib/default.nix
@@ -50,6 +50,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/vmagamedov/grpclib";
     changelog = "https://github.com/vmagamedov/grpclib/blob/v${version}/docs/changelog/index.rst";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ nikstur ];
   };
 }
