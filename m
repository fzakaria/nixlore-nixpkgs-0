From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.bilibili-api-python: remove update script
Date: Wed, 08 Oct 2025 18:19:57 +0000
Message-ID: <450016.patch.9f1c919d75bb@nixpkgs.nixlore.dev>
In-Reply-To: <450016@nixpkgs.nixlore.dev>
References: <450016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450016/commits/9f1c919d75bb7f5cd60d9bd99c1d5a01034cfece
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed the unused nix-update-script from the package.
---
 .../python-modules/bilibili-api-python/default.nix            | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/bilibili-api-python/default.nix b/pkgs/development/python-modules/bilibili-api-python/default.nix
index aaa7b1b9c3dc..15daa93fd125 100644
--- a/pkgs/development/python-modules/bilibili-api-python/default.nix
+++ b/pkgs/development/python-modules/bilibili-api-python/default.nix
@@ -20,8 +20,8 @@
   setuptools-scm,
   tqdm,
   yarl,
-  nix-update-script,
 }:
+
 buildPythonPackage rec {
   pname = "bilibili-api-python";
   version = "17.4.0";
@@ -69,8 +69,6 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "bilibili_api" ];
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     changelog = "https://github.com/Nemo2011/bilibili-api/releases/tag/${version}";
     description = "Python module providing convenient integration for various Bilibili API along with some additional common features";
