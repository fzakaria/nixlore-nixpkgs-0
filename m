From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pgmpy: 1.0.0-unstable-2025-12-20 -> 1.1.0
Date: Tue, 10 Mar 2026 04:20:52 +0000
Message-ID: <498447.patch.e54422a7dd93@nixpkgs.nixlore.dev>
In-Reply-To: <498447@nixpkgs.nixlore.dev>
References: <498447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498447/commits/e54422a7dd93ad2aa8ed0c507d62f8ba6e4dd26d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pgmpy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pgmpy/default.nix b/pkgs/development/python-modules/pgmpy/default.nix
index 3a473f07c388..295c936b3d5f 100644
--- a/pkgs/development/python-modules/pgmpy/default.nix
+++ b/pkgs/development/python-modules/pgmpy/default.nix
@@ -28,7 +28,7 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "pgmpy";
-  version = "1.0.0-unstable-2025-12-20";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
