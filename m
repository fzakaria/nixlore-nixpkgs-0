From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.etuples: 0.3.10 -> 0.3.11
Date: Fri, 24 Oct 2025 22:53:23 +0000
Message-ID: <455392.patch.ac8d43d6e3a6@nixpkgs.nixlore.dev>
In-Reply-To: <455392@nixpkgs.nixlore.dev>
References: <455392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455392/commits/ac8d43d6e3a67472520bb69b719ec7c4cad402fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/etuples/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/etuples/default.nix b/pkgs/development/python-modules/etuples/default.nix
index cbdcba528193..258e5e9ee92a 100644
--- a/pkgs/development/python-modules/etuples/default.nix
+++ b/pkgs/development/python-modules/etuples/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "etuples";
-  version = "0.3.10";
+  version = "0.3.11";
   pyproject = true;
 
   src = fetchFromGitHub {
