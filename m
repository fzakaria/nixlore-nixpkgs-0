From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.harbor-python: 1.6.0 -> 1.7.0
Date: Wed, 09 Dec 2026 11:33:37 +0000
Message-ID: <599790.patch.34061bbdbdc9@nixpkgs.nixlore.dev>
In-Reply-To: <599790@nixpkgs.nixlore.dev>
References: <599790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599790/commits/34061bbdbdc9599097a0657770f081392e3b71b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/harbor-python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/harbor-python/default.nix b/pkgs/development/python-modules/harbor-python/default.nix
index 77a35703ae61..ee5a4c3c0613 100644
--- a/pkgs/development/python-modules/harbor-python/default.nix
+++ b/pkgs/development/python-modules/harbor-python/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "harbor-python";
-  version = "1.6.0";
+  version = "1.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Harbor-Systems";
     repo = "harbor-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-868eU9viOJvCv7DGEIPW/NEtFSwOjZkBNAd+ScQmCEk=";
+    hash = "sha256-1Fa1L5klcGWxcMBGU12Nqo9nlbMWxt3UM6tKPpbjnL0=";
   };
 
   build-system = [ hatchling ];
