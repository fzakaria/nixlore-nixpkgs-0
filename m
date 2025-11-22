From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.aioquic: remove disabled
Date: Sat, 22 Nov 2025 15:17:04 +0000
Message-ID: <464021.patch.28edcd6927c8@nixpkgs.nixlore.dev>
In-Reply-To: <464021@nixpkgs.nixlore.dev>
References: <464021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464021/commits/28edcd6927c803bff9c69ada48e7392534abc94b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioquic/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/aioquic/default.nix b/pkgs/development/python-modules/aioquic/default.nix
index 24127f96b45e..3c349ae6095f 100644
--- a/pkgs/development/python-modules/aioquic/default.nix
+++ b/pkgs/development/python-modules/aioquic/default.nix
@@ -8,7 +8,6 @@
   pylsqpack,
   pyopenssl,
   pytestCheckHook,
-  pythonOlder,
   setuptools,
   service-identity,
 }:
@@ -18,8 +17,6 @@ buildPythonPackage rec {
   version = "1.3.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-KNBwshg+PnmvqdTnvVWJYNDVOuuYvAzwo1iyebp5fJI=";
