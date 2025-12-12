From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.approvaltests: remove outdated version workaround
Date: Fri, 12 Dec 2025 21:38:54 +0000
Message-ID: <470254.patch.127e75973318@nixpkgs.nixlore.dev>
In-Reply-To: <470254@nixpkgs.nixlore.dev>
References: <470254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470254/commits/127e759733189dd14187736ce06013561503f899
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/approvaltests/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/approvaltests/default.nix b/pkgs/development/python-modules/approvaltests/default.nix
index 24ed38401712..dfd246335670 100644
--- a/pkgs/development/python-modules/approvaltests/default.nix
+++ b/pkgs/development/python-modules/approvaltests/default.nix
@@ -36,8 +36,6 @@ buildPythonPackage rec {
     substituteInPlace setup.py \
       --replace-fail "from setup_utils" "from setup.setup_utils"
 
-    echo 'version_number = "${version}"' > version.py
-
     patchShebangs internal_documentation/scripts
   '';
 
