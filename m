From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nanomsg: 1.0-unstable-2018-05-28 -> 1.0
Date: Fri, 27 Nov 2026 00:50:44 +0000
Message-ID: <593929.patch.84dedbc736bf@nixpkgs.nixlore.dev>
In-Reply-To: <593929@nixpkgs.nixlore.dev>
References: <593929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593929/commits/84dedbc736bf917d8a4c6f951599c16367bca130
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nanomsg/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/nanomsg/default.nix b/pkgs/development/python-modules/nanomsg/default.nix
index f39e3b1fbfd8..2cec849375dc 100644
--- a/pkgs/development/python-modules/nanomsg/default.nix
+++ b/pkgs/development/python-modules/nanomsg/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage {
   pname = "nanomsg";
-  version = "1.0-unstable-2018-05-28";
+  version = "1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
