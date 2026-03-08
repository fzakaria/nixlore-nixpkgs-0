From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mailchecker: 6.0.19 -> 6.0.20
Date: Sun, 08 Mar 2026 07:02:45 +0000
Message-ID: <497825.patch.fd59d3d220e8@nixpkgs.nixlore.dev>
In-Reply-To: <497825@nixpkgs.nixlore.dev>
References: <497825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497825/commits/fd59d3d220e8017b6588c9d1778aa812b104456c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mailchecker/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mailchecker/default.nix b/pkgs/development/python-modules/mailchecker/default.nix
index 6120717368f6..4563e2050f65 100644
--- a/pkgs/development/python-modules/mailchecker/default.nix
+++ b/pkgs/development/python-modules/mailchecker/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage rec {
   pname = "mailchecker";
-  version = "6.0.19";
+  version = "6.0.20";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-MuLQdGiFZbhd/1Zc+VnTo3UW3EAyISzz/c1F3D0F2UE=";
+    hash = "sha256-lT4WxafcpOXbxJfInRjDx1x+mvZMBa7m0ASvr4oD64o=";
   };
 
   build-system = [ setuptools ];
