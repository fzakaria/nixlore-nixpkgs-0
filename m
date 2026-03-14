From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scspell: 2.3.0-unstable-2025-04-06 -> 2.3
Date: Sat, 14 Mar 2026 07:07:40 +0000
Message-ID: <499767.patch.55c9599abf9d@nixpkgs.nixlore.dev>
In-Reply-To: <499767@nixpkgs.nixlore.dev>
References: <499767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499767/commits/55c9599abf9d3108e75b55bccc65dae06c0eb590
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scspell/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/scspell/default.nix b/pkgs/development/python-modules/scspell/default.nix
index ea3ec58f4694..3265fb8a3eae 100644
--- a/pkgs/development/python-modules/scspell/default.nix
+++ b/pkgs/development/python-modules/scspell/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage {
   pname = "scspell";
-  version = "2.3.0-unstable-2025-04-06";
+  version = "2.3";
   pyproject = true;
 
   src = fetchFromGitHub {
