From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] python3Packages.snitun: 0.45.1 -> 0.47.0
Date: Tue, 18 Aug 2026 19:12:36 +0000
Message-ID: <554025.patch.29872c0cabf5@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025/commits/29872c0cabf5f7f9a8f1bceb1d0029441558ae8e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/snitun/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/snitun/default.nix b/pkgs/development/python-modules/snitun/default.nix
index b3f009956444..b18c6b3dbe4a 100644
--- a/pkgs/development/python-modules/snitun/default.nix
+++ b/pkgs/development/python-modules/snitun/default.nix
@@ -39,6 +39,7 @@ buildPythonPackage rec {
   dependencies = [
     aiohttp
     cryptography
+    trustme
   ];
 
   nativeCheckInputs = [
