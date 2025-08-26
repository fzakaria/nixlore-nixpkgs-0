From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyxl3: 1.4 -> 1.1
Date: Tue, 26 Aug 2025 16:36:36 +0000
Message-ID: <437177.patch.ea03383f3bb7@nixpkgs.nixlore.dev>
In-Reply-To: <437177@nixpkgs.nixlore.dev>
References: <437177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437177/commits/ea03383f3bb7074bace3f68476ae1a1c2612e4cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyxl3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyxl3/default.nix b/pkgs/development/python-modules/pyxl3/default.nix
index fbe09edf07a0..b113808f151f 100644
--- a/pkgs/development/python-modules/pyxl3/default.nix
+++ b/pkgs/development/python-modules/pyxl3/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage {
   pname = "pyxl3";
-  version = "1.4";
+  version = "1.1";
   format = "setuptools";
   disabled = isPy27;
 
