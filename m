From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-icdiff: 0.5-unstable-2024-09-04 -> 0.5
Date: Wed, 27 Aug 2025 18:24:30 +0000
Message-ID: <437610.patch.5a09585b6f6c@nixpkgs.nixlore.dev>
In-Reply-To: <437610@nixpkgs.nixlore.dev>
References: <437610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437610/commits/5a09585b6f6cf63e95ef0b276cfe3dd5215a7ff5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-icdiff/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytest-icdiff/default.nix b/pkgs/development/python-modules/pytest-icdiff/default.nix
index 6b0ba2adfd42..49f29136c39e 100644
--- a/pkgs/development/python-modules/pytest-icdiff/default.nix
+++ b/pkgs/development/python-modules/pytest-icdiff/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "pytest-icdiff";
-  version = "0.5-unstable-2024-09-04";
+  version = "0.5";
   pyproject = true;
 
   src = fetchFromGitHub {
