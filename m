From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cliche: 0.10.108 -> 0.22.9
Date: Thu, 23 Apr 2026 01:04:36 +0000
Message-ID: <512612.patch.87b199b61466@nixpkgs.nixlore.dev>
In-Reply-To: <512612@nixpkgs.nixlore.dev>
References: <512612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512612/commits/87b199b61466510b400545125d95390c3d170896
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cliche/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cliche/default.nix b/pkgs/development/python-modules/cliche/default.nix
index d7ccb36e2e12..ec86d984f754 100644
--- a/pkgs/development/python-modules/cliche/default.nix
+++ b/pkgs/development/python-modules/cliche/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage {
   pname = "cliche";
-  version = "0.10.108";
+  version = "0.22.9";
   format = "setuptools";
 
   src = fetchFromGitHub {
