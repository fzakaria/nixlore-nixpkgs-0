From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.trakit: 0.2.2 -> 0.2.4
Date: Mon, 28 Jul 2025 08:49:12 +0000
Message-ID: <429038.patch.6cb9515a1801@nixpkgs.nixlore.dev>
In-Reply-To: <429038@nixpkgs.nixlore.dev>
References: <429038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429038/commits/6cb9515a180139d0c8cc5e013b5adb4b234104db
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trakit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/trakit/default.nix b/pkgs/development/python-modules/trakit/default.nix
index 5fbe67a6cf17..387c8a84812a 100644
--- a/pkgs/development/python-modules/trakit/default.nix
+++ b/pkgs/development/python-modules/trakit/default.nix
@@ -20,7 +20,7 @@
 
 buildPythonPackage rec {
   pname = "trakit";
-  version = "0.2.2";
+  version = "0.2.4";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -29,7 +29,7 @@ buildPythonPackage rec {
     owner = "ratoaq2";
     repo = "trakit";
     rev = version;
-    hash = "sha256-VV+pdsQ5WEALYZgu4AmvNce1rCTLSYPZtTMjh+aExsU=";
+    hash = "sha256-2BOFrFpPtJx8diOoXEftj5d9/byzkNZOyaxwGkzAjfg=";
   };
 
   build-system = [ poetry-core ];
