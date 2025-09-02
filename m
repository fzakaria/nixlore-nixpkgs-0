From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snapper-gui: 2020-10-20 -> 0.1
Date: Tue, 02 Sep 2025 03:51:18 +0000
Message-ID: <439413.patch.4bffd091cf44@nixpkgs.nixlore.dev>
In-Reply-To: <439413@nixpkgs.nixlore.dev>
References: <439413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439413/commits/4bffd091cf446f6e6bdf14ab0de5828e37df7906
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snapper-gui/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sn/snapper-gui/package.nix b/pkgs/by-name/sn/snapper-gui/package.nix
index f053b72010b7..628f807d4e59 100644
--- a/pkgs/by-name/sn/snapper-gui/package.nix
+++ b/pkgs/by-name/sn/snapper-gui/package.nix
@@ -13,7 +13,7 @@
 
 python3Packages.buildPythonApplication {
   pname = "snapper-gui";
-  version = "2020-10-20";
+  version = "0.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
