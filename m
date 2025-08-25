From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.blurhash: 1.1.4 -> 1.1.5
Date: Mon, 25 Aug 2025 07:03:16 +0000
Message-ID: <436697.patch.8199cca2e6dc@nixpkgs.nixlore.dev>
In-Reply-To: <436697@nixpkgs.nixlore.dev>
References: <436697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436697/commits/8199cca2e6dcfdd68a4a97dd4fb7b19a6c7cf2f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/blurhash/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/blurhash/default.nix b/pkgs/development/python-modules/blurhash/default.nix
index 3397e12f57c4..7c84fae14511 100644
--- a/pkgs/development/python-modules/blurhash/default.nix
+++ b/pkgs/development/python-modules/blurhash/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage {
   pname = "blurhash";
-  version = "1.1.4";
+  version = "1.1.5";
   format = "setuptools";
 
   src = fetchFromGitHub {
