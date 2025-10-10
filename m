From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-mapnik: 3.0.16-unstable-2024-02-22 -> 3.0.16
Date: Fri, 10 Oct 2025 05:35:57 +0000
Message-ID: <450562.patch.04a20d02ad08@nixpkgs.nixlore.dev>
In-Reply-To: <450562@nixpkgs.nixlore.dev>
References: <450562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450562/commits/04a20d02ad08c0153cfca2b9eed484a847e29e59
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-mapnik/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-mapnik/default.nix b/pkgs/development/python-modules/python-mapnik/default.nix
index 5fd085781c54..e133a8ad5d81 100644
--- a/pkgs/development/python-modules/python-mapnik/default.nix
+++ b/pkgs/development/python-modules/python-mapnik/default.nix
@@ -28,7 +28,7 @@
 
 buildPythonPackage rec {
   pname = "python-mapnik";
-  version = "3.0.16-unstable-2024-02-22";
+  version = "3.0.16";
   pyproject = true;
 
   src = fetchFromGitHub {
