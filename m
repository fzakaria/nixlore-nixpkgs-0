From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.harbor-python: 1.5.0 -> 1.6.0
Date: Tue, 22 Sep 2026 03:21:14 +0000
Message-ID: <565711.patch.76eb4aae5f28@nixpkgs.nixlore.dev>
In-Reply-To: <565711@nixpkgs.nixlore.dev>
References: <565711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565711/commits/76eb4aae5f28c1f9e0141e1afd455ec5c99d118c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/harbor-python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/harbor-python/default.nix b/pkgs/development/python-modules/harbor-python/default.nix
index 7a601cadc82d..77a35703ae61 100644
--- a/pkgs/development/python-modules/harbor-python/default.nix
+++ b/pkgs/development/python-modules/harbor-python/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "harbor-python";
-  version = "1.5.0";
+  version = "1.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Harbor-Systems";
     repo = "harbor-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sdC7b355JlkliTXiPbSPKykRQ8QJ83CVEMoT53+lVj8=";
+    hash = "sha256-868eU9viOJvCv7DGEIPW/NEtFSwOjZkBNAd+ScQmCEk=";
   };
 
   build-system = [ hatchling ];
