From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.e3-core: add missing resolvelib
Date: Mon, 29 Sep 2025 18:08:14 +0000
Message-ID: <447254.patch.b3d4f012c991@nixpkgs.nixlore.dev>
In-Reply-To: <447254@nixpkgs.nixlore.dev>
References: <447254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447254/commits/b3d4f012c991ce58f7ecd002d5333264b10f4c7c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/e3-core/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/e3-core/default.nix b/pkgs/development/python-modules/e3-core/default.nix
index 3c5f7e79ee60..6645c0fc1fd6 100644
--- a/pkgs/development/python-modules/e3-core/default.nix
+++ b/pkgs/development/python-modules/e3-core/default.nix
@@ -14,6 +14,7 @@
   requests-cache,
   requests-toolbelt,
   requests,
+  resolvelib,
   setuptools,
   stevedore,
   tqdm,
@@ -45,6 +46,7 @@ buildPythonPackage rec {
     requests
     requests-cache
     requests-toolbelt
+    resolvelib
     stevedore
     tqdm
   ]
