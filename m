From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python31{3,4}.pkgs.crate: fix changelog url
Date: Tue, 28 Apr 2026 08:37:29 +0000
Message-ID: <514355.patch.ed754caf2a98@nixpkgs.nixlore.dev>
In-Reply-To: <514355@nixpkgs.nixlore.dev>
References: <514355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514355/commits/ed754caf2a989768d8665c5fef820f9b779ed3b7
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/crate/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/crate/default.nix b/pkgs/development/python-modules/crate/default.nix
index f0f36c5833d8..854b034af747 100644
--- a/pkgs/development/python-modules/crate/default.nix
+++ b/pkgs/development/python-modules/crate/default.nix
@@ -67,7 +67,7 @@ buildPythonPackage rec {
   meta = {
     homepage = "https://github.com/crate/crate-python";
     description = "Python client library for CrateDB";
-    changelog = "https://github.com/crate/crate-python/blob/${version}/CHANGES.txt";
+    changelog = "https://github.com/crate/crate-python/blob/${version}/CHANGES.rst";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ doronbehar ];
   };
