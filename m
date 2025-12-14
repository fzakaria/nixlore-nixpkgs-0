From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python313Packages.qtile-extras: parallelize tests
Date: Sun, 14 Dec 2025 19:21:29 +0000
Message-ID: <470821.patch.9dec0121fa84@nixpkgs.nixlore.dev>
In-Reply-To: <470821@nixpkgs.nixlore.dev>
References: <470821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470821/commits/9dec0121fa84520fc6a4812b641799bf67b730c6
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qtile-extras/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/qtile-extras/default.nix b/pkgs/development/python-modules/qtile-extras/default.nix
index 7c2a35db3531..1739244c8dd9 100644
--- a/pkgs/development/python-modules/qtile-extras/default.nix
+++ b/pkgs/development/python-modules/qtile-extras/default.nix
@@ -12,6 +12,7 @@
   pytest-asyncio,
   pytest-lazy-fixture,
   pytest-rerunfailures,
+  pytest-xdist,
   pytestCheckHook,
   python-dateutil,
   qtile,
@@ -45,6 +46,7 @@ buildPythonPackage rec {
     pytest-asyncio
     pytest-lazy-fixture
     pytest-rerunfailures
+    pytest-xdist
     pytestCheckHook
     python-dateutil
     qtile
