From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.test2ref: enable __structuredAttrs
Date: Mon, 27 Apr 2026 00:21:29 +0000
Message-ID: <513821.patch.42908f73091a@nixpkgs.nixlore.dev>
In-Reply-To: <513821@nixpkgs.nixlore.dev>
References: <513821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513821/commits/42908f73091ab18e2627d17fd0fddfc27a95a0f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/test2ref/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/test2ref/default.nix b/pkgs/development/python-modules/test2ref/default.nix
index 345c8e4de8e2..3dfaf492a5bb 100644
--- a/pkgs/development/python-modules/test2ref/default.nix
+++ b/pkgs/development/python-modules/test2ref/default.nix
@@ -18,6 +18,7 @@ buildPythonPackage rec {
   pname = "test2ref";
   version = "1.2.3";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "nbiotcloud";
