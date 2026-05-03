From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/20] python3Packages.argh: fix changelog
Date: Sun, 03 May 2026 09:51:06 +0000
Message-ID: <516067.patch.3c09d36437f6@nixpkgs.nixlore.dev>
In-Reply-To: <516067@nixpkgs.nixlore.dev>
References: <516067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516067/commits/3c09d36437f6078744a0f4a7d4f56ec52fe0e42e
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

new file path
---
 pkgs/development/python-modules/argh/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/argh/default.nix b/pkgs/development/python-modules/argh/default.nix
index 7ff4d658370f..446e8f4e30c6 100644
--- a/pkgs/development/python-modules/argh/default.nix
+++ b/pkgs/development/python-modules/argh/default.nix
@@ -37,7 +37,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "argh" ];
 
   meta = {
-    changelog = "https://github.com/neithere/argh/blob/v${version}/CHANGES";
+    changelog = "https://github.com/neithere/argh/blob/v${version}/CHANGELOG.rst";
     homepage = "https://github.com/neithere/argh";
     description = "Unobtrusive argparse wrapper with natural syntax";
     license = lib.licenses.lgpl3Plus;
