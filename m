From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pyinputevent: fix version scheme
Date: Mon, 03 Aug 2026 22:02:23 +0000
Message-ID: <548952.patch.09744ee6559a@nixpkgs.nixlore.dev>
In-Reply-To: <548952@nixpkgs.nixlore.dev>
References: <548952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548952/commits/09744ee6559a9b1fd94b30e2d0a6a63afd268dae
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyinputevent/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyinputevent/default.nix b/pkgs/development/python-modules/pyinputevent/default.nix
index c3d226a416c0..d487aff039ca 100644
--- a/pkgs/development/python-modules/pyinputevent/default.nix
+++ b/pkgs/development/python-modules/pyinputevent/default.nix
@@ -6,7 +6,7 @@
 
 buildPythonPackage {
   pname = "pyinputevent";
-  version = "2016-10-18";
+  version = "0.1-unstable-2015-10-18";
   format = "setuptools";
 
   src = fetchFromGitHub {
