From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bioawk: fix version
Date: Mon, 27 Jul 2026 23:10:01 +0000
Message-ID: <546472.patch.1530a9306893@nixpkgs.nixlore.dev>
In-Reply-To: <546472@nixpkgs.nixlore.dev>
References: <546472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546472/commits/1530a9306893c50a00e46089039d6f0d56f6fc80
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bioawk/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/bioawk/package.nix b/pkgs/by-name/bi/bioawk/package.nix
index c116831eb63e..fbbea121256f 100644
--- a/pkgs/by-name/bi/bioawk/package.nix
+++ b/pkgs/by-name/bi/bioawk/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation {
   pname = "bioawk";
-  version = "unstable-2017-09-11";
+  version = "1.0-unstable-2017-09-11";
 
   src = fetchFromGitHub {
     owner = "lh3";
