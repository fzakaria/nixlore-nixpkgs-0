From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snapper-gui: 0.1-unstable-2022-06-26 -> 0-unstable-2022-06-26
Date: Mon, 18 May 2026 17:21:34 +0000
Message-ID: <521642.patch.bef98a237acf@nixpkgs.nixlore.dev>
In-Reply-To: <521642@nixpkgs.nixlore.dev>
References: <521642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521642/commits/bef98a237acf7bb4502259447960d28950938343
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
