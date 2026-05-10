From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snapper-gui: 0.1-unstable-2022-06-26 -> 0-unstable-2022-06-26
Date: Sun, 10 May 2026 10:01:56 +0000
Message-ID: <518636.patch.d9731c35736e@nixpkgs.nixlore.dev>
In-Reply-To: <518636@nixpkgs.nixlore.dev>
References: <518636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518636/commits/d9731c35736e602f4e97b774ea66d8dd15c5b60e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snapper-gui/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sn/snapper-gui/package.nix b/pkgs/by-name/sn/snapper-gui/package.nix
index c7cc77490222..d8b1ea07081c 100644
--- a/pkgs/by-name/sn/snapper-gui/package.nix
+++ b/pkgs/by-name/sn/snapper-gui/package.nix
@@ -14,7 +14,7 @@
 
 python3Packages.buildPythonApplication {
   pname = "snapper-gui";
-  version = "0.1-unstable-2022-06-26";
+  version = "0-unstable-2022-06-26";
   format = "setuptools";
 
   src = fetchFromGitHub {
