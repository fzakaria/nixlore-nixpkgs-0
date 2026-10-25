From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyngrok: 8.1.2 -> 9.0.3
Date: Sun, 25 Oct 2026 16:51:22 +0000
Message-ID: <578894.patch.a9ed44762425@nixpkgs.nixlore.dev>
In-Reply-To: <578894@nixpkgs.nixlore.dev>
References: <578894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578894/commits/a9ed44762425ce436e3214c85c222c5ed27dd22f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyngrok/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyngrok/default.nix b/pkgs/development/python-modules/pyngrok/default.nix
index f8c426a9bd17..ae8b30dab52c 100644
--- a/pkgs/development/python-modules/pyngrok/default.nix
+++ b/pkgs/development/python-modules/pyngrok/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyngrok";
-  version = "8.1.2";
+  version = "9.0.3";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-O1OD7H3EZGrA0EZDXrWMbNHLyaytcObe4BKwXcJbBwo=";
+    hash = "sha256-jvv9+nppzOtIV+AyfQ8u50VCfAPr9z9vHwewmtJHBhs=";
   };
 
   build-system = [ setuptools ];
