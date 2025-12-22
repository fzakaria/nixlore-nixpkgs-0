From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mediapy: 1.2.5 -> 1.2.6
Date: Mon, 22 Dec 2025 07:36:42 +0000
Message-ID: <473206.patch.a90fa6cbd965@nixpkgs.nixlore.dev>
In-Reply-To: <473206@nixpkgs.nixlore.dev>
References: <473206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473206/commits/a90fa6cbd965d7162776a835bff59fb209e623cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mediapy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mediapy/default.nix b/pkgs/development/python-modules/mediapy/default.nix
index de5dc2ed90eb..5bdb085b1a1e 100644
--- a/pkgs/development/python-modules/mediapy/default.nix
+++ b/pkgs/development/python-modules/mediapy/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage rec {
   pname = "mediapy";
-  version = "1.2.5";
+  version = "1.2.6";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-LHpMUXBLJmQnNxkKbl++qCYLAn/enZnGRKZwJVquhg8=";
+    hash = "sha256-LIZs+goXAhP3cbHdVYSi6C2NDcD6lJgvg+KarifknIM=";
   };
 
   nativeBuildInputs = [ flit-core ];
