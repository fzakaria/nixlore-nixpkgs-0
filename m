From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylibjpeg-data: unstable-2024-03-28 -> 0-unstable-2024-03-28
Date: Sat, 21 Nov 2026 06:21:28 +0000
Message-ID: <591183.patch.91b2b77a20be@nixpkgs.nixlore.dev>
In-Reply-To: <591183@nixpkgs.nixlore.dev>
References: <591183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591183/commits/91b2b77a20be1569bc99a86318324f455412c47d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylibjpeg-data/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pylibjpeg-data/default.nix b/pkgs/development/python-modules/pylibjpeg-data/default.nix
index 910ca262ed17..e4a8e809030b 100644
--- a/pkgs/development/python-modules/pylibjpeg-data/default.nix
+++ b/pkgs/development/python-modules/pylibjpeg-data/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage {
   pname = "pylibjpeg-data";
-  version = "unstable-2024-03-28";
+  version = "0-unstable-2024-03-28";
   pyproject = true;
 
   src = fetchFromGitHub {
