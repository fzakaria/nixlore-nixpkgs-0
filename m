From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.semchunk: 3.2.2 -> 3.2.5
Date: Tue, 28 Oct 2025 19:02:39 +0000
Message-ID: <456537.patch.825f0a3e7b9a@nixpkgs.nixlore.dev>
In-Reply-To: <456537@nixpkgs.nixlore.dev>
References: <456537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456537/commits/825f0a3e7b9ac9492a36b3e5b5d21f8be38af7d9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/semchunk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/semchunk/default.nix b/pkgs/development/python-modules/semchunk/default.nix
index 21fff736d36e..988fd74b2d26 100644
--- a/pkgs/development/python-modules/semchunk/default.nix
+++ b/pkgs/development/python-modules/semchunk/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "semchunk";
-  version = "3.2.2";
+  version = "3.2.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "isaacus-dev";
     repo = "semchunk";
     tag = "v${version}";
-    hash = "sha256-bZe5QOFYY0LUUhv2T8B5xuzpCQ0XHtgS3ef12ZhxKvw=";
+    hash = "sha256-LUMpERJ8bZkpRn0Tay0BoDXmRgPaV7z0LulpTILHgjk=";
   };
 
   build-system = [
