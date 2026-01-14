From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/21] python3Packages.raincloudy: remove superfluous pythonOlder
Date: Wed, 14 Jan 2026 09:28:51 +0000
Message-ID: <479981.patch.97a0f1fa0482@nixpkgs.nixlore.dev>
In-Reply-To: <479981@nixpkgs.nixlore.dev>
References: <479981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479981/commits/97a0f1fa0482ee811d1e4e949327270b76cc95a0
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/raincloudy/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/raincloudy/default.nix b/pkgs/development/python-modules/raincloudy/default.nix
index 58973cc8a0a0..120ffc25b80f 100644
--- a/pkgs/development/python-modules/raincloudy/default.nix
+++ b/pkgs/development/python-modules/raincloudy/default.nix
@@ -10,7 +10,6 @@
   pytest-aiohttp,
   pytestCheckHook,
   pythonAtLeast,
-  pythonOlder,
   requests,
   requests-mock,
   setuptools,
@@ -25,7 +24,7 @@ buildPythonPackage rec {
   pypriject = true;
 
   # https://github.com/vanstinator/raincloudy/issues/65
-  disabled = pythonOlder "3.7" || pythonAtLeast "3.12";
+  disabled = pythonAtLeast "3.12";
 
   src = fetchFromGitHub {
     owner = "vanstinator";
