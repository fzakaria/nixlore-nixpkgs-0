From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dopy: 2016-01-04 -> 0.2
Date: Thu, 28 Aug 2025 10:05:41 +0000
Message-ID: <437864.patch.6ddd2d013ac6@nixpkgs.nixlore.dev>
In-Reply-To: <437864@nixpkgs.nixlore.dev>
References: <437864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437864/commits/6ddd2d013ac648cf203360364b851455361cc3b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dopy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dopy/default.nix b/pkgs/development/python-modules/dopy/default.nix
index 684f4c17ad45..9fbb676ea66a 100644
--- a/pkgs/development/python-modules/dopy/default.nix
+++ b/pkgs/development/python-modules/dopy/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage {
   pname = "dopy";
-  version = "2016-01-04";
+  version = "0.2";
   format = "setuptools";
 
   src = pkgs.fetchFromGitHub {
