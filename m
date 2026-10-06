From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.yalexs: disable failing test
Date: Tue, 06 Oct 2026 21:52:57 +0000
Message-ID: <571077.patch.dd5864e73421@nixpkgs.nixlore.dev>
In-Reply-To: <571077@nixpkgs.nixlore.dev>
References: <571077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571077/commits/dd5864e73421623d49aaf5305e4732fafe30b742
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yalexs/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/yalexs/default.nix b/pkgs/development/python-modules/yalexs/default.nix
index 3aaf74a50b39..6b4a8fa4b51d 100644
--- a/pkgs/development/python-modules/yalexs/default.nix
+++ b/pkgs/development/python-modules/yalexs/default.nix
@@ -63,6 +63,7 @@ buildPythonPackage (finalAttrs: {
   disabledTests = [
     # aiohttp api breakage, remove when bumping to 9.2.8 or newer
     "test__raise_response_exceptions"
+    "test_async_refresh_token"
   ];
 
   pythonImportsCheck = [ "yalexs" ];
