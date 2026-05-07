From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.affinegap: add comment documenting skipBulkUpdate
Date: Thu, 07 May 2026 21:32:22 +0000
Message-ID: <517814.patch.86fe8c896d31@nixpkgs.nixlore.dev>
In-Reply-To: <517814@nixpkgs.nixlore.dev>
References: <517814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517814/commits/86fe8c896d31df180a0baacf1f39b2040002fc9f
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/affinegap/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/affinegap/default.nix b/pkgs/development/python-modules/affinegap/default.nix
index 994e32f831c2..914acba0604c 100644
--- a/pkgs/development/python-modules/affinegap/default.nix
+++ b/pkgs/development/python-modules/affinegap/default.nix
@@ -41,6 +41,7 @@ buildPythonPackage rec {
     "affinegap"
   ];
 
+  # Bulk updater will see an older tag ending with a "2" and switch to it
   passthru.skipBulkUpdate = true;
 
   meta = {
