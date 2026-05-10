From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.python-tds: enable __darwinAllowLocalNetworking
Date: Sun, 10 May 2026 06:57:23 +0000
Message-ID: <518604.patch.bd336678967f@nixpkgs.nixlore.dev>
In-Reply-To: <518604@nixpkgs.nixlore.dev>
References: <518604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518604/commits/bd336678967f5186911c27e37f56f75ac701f8e9
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-tds/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/python-tds/default.nix b/pkgs/development/python-modules/python-tds/default.nix
index 47a92955dd7f..470fcff2092a 100644
--- a/pkgs/development/python-modules/python-tds/default.nix
+++ b/pkgs/development/python-modules/python-tds/default.nix
@@ -74,6 +74,8 @@ buildPythonPackage rec {
     "test_encrypted_socket"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   pythonImportsCheck = [ "pytds" ];
 
   meta = {
