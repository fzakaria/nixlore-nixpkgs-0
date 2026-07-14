From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.june-analytics-python: fix version scheme
Date: Tue, 14 Jul 2026 23:04:00 +0000
Message-ID: <541987.patch.cd496692a3b5@nixpkgs.nixlore.dev>
In-Reply-To: <541987@nixpkgs.nixlore.dev>
References: <541987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541987/commits/cd496692a3b57016022b5a83e5d1b218085dc3c7
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/june-analytics-python/default.nix            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/june-analytics-python/default.nix b/pkgs/development/python-modules/june-analytics-python/default.nix
index 11866121c9bb..37d0a4c204c4 100644
--- a/pkgs/development/python-modules/june-analytics-python/default.nix
+++ b/pkgs/development/python-modules/june-analytics-python/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage {
   pname = "june-analytics-python";
-  version = "unstable-2022-07-26";
+  version = "2.3.0-unstable-2022-07-26";
   pyproject = true;
 
   src = fetchFromGitHub {
