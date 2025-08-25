From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lomond: 0.3.3 -> 0.3.2
Date: Mon, 25 Aug 2025 07:11:03 +0000
Message-ID: <436699.patch.a0d7d5c6098d@nixpkgs.nixlore.dev>
In-Reply-To: <436699@nixpkgs.nixlore.dev>
References: <436699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436699/commits/a0d7d5c6098dbccb4ecc59af3a29a0b30496be47
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lomond/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/lomond/default.nix b/pkgs/development/python-modules/lomond/default.nix
index 027e068fa544..b81cf0be4a5c 100644
--- a/pkgs/development/python-modules/lomond/default.nix
+++ b/pkgs/development/python-modules/lomond/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "lomond";
-  version = "0.3.3";
+  version = "0.3.2";
   format = "setuptools";
 
   src = fetchFromGitHub {
