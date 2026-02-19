From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.scikit-build-core: avoid rebuilds on linux
Date: Thu, 19 Feb 2026 12:42:24 +0000
Message-ID: <492085.patch.b9377a648392@nixpkgs.nixlore.dev>
In-Reply-To: <492085@nixpkgs.nixlore.dev>
References: <492085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492085/commits/b9377a648392f6bc72a9c78251a4ff93b8977052
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now.  We'll clean this up on staging.
---
 pkgs/development/python-modules/scikit-build-core/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/scikit-build-core/default.nix b/pkgs/development/python-modules/scikit-build-core/default.nix
index 5e2e86cca1d8..b91e36b4fac8 100644
--- a/pkgs/development/python-modules/scikit-build-core/default.nix
+++ b/pkgs/development/python-modules/scikit-build-core/default.nix
@@ -49,6 +49,8 @@ buildPythonPackage rec {
     })
   ];
 
+  postPatch = "";
+
   build-system = [
     hatch-vcs
     hatchling
