From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.yapsy: 1.12.2-unstable-2023-03-29 -> release_Yapsy-1.12.2
Date: Sun, 24 Aug 2025 19:51:10 +0000
Message-ID: <436561.patch.dc46d6e4a960@nixpkgs.nixlore.dev>
In-Reply-To: <436561@nixpkgs.nixlore.dev>
References: <436561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436561/commits/dc46d6e4a96078ba4712ee8e762f2cd1afe1e498
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yapsy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/yapsy/default.nix b/pkgs/development/python-modules/yapsy/default.nix
index 256d421f918f..0f347054c2de 100644
--- a/pkgs/development/python-modules/yapsy/default.nix
+++ b/pkgs/development/python-modules/yapsy/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "yapsy";
-  version = "1.12.2-unstable-2023-03-29";
+  version = "release_Yapsy-1.12.2";
   pyproject = true;
 
   src = fetchFromGitHub {
