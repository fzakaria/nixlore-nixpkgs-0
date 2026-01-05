From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python313Packages.cmudict: update changelog entry
Date: Mon, 05 Jan 2026 05:39:06 +0000
Message-ID: <477045.patch.82d8751b6c50@nixpkgs.nixlore.dev>
In-Reply-To: <477045@nixpkgs.nixlore.dev>
References: <477045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477045/commits/82d8751b6c50e576c086179200b3f1f8f218f8b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cmudict/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cmudict/default.nix b/pkgs/development/python-modules/cmudict/default.nix
index e13e07b23717..54791fad377b 100644
--- a/pkgs/development/python-modules/cmudict/default.nix
+++ b/pkgs/development/python-modules/cmudict/default.nix
@@ -33,7 +33,7 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/prosegrinder/python-cmudict/blob/main/CHANGELOG.md";
+    changelog = "https://github.com/prosegrinder/python-cmudict/blob/v${version}/CHANGELOG.md";
     description = "A versioned python wrapper package for The CMU Pronouncing Dictionary data files";
     homepage = "https://pypi.org/project/cmudict/";
     license = lib.licenses.gpl3Only;
