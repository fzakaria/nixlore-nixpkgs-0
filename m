From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysma: 1.1.9 -> 1.1.10
Date: Thu, 14 May 2026 10:35:32 +0000
Message-ID: <520070.patch.17b6f26ff751@nixpkgs.nixlore.dev>
In-Reply-To: <520070@nixpkgs.nixlore.dev>
References: <520070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520070/commits/17b6f26ff7519d65812c825e2d075079ac8b2627
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysma/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysma/default.nix b/pkgs/development/python-modules/pysma/default.nix
index cb56c2626847..13a56bcaabde 100644
--- a/pkgs/development/python-modules/pysma/default.nix
+++ b/pkgs/development/python-modules/pysma/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pysma";
-  version = "1.1.9";
+  version = "1.1.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kellerza";
     repo = "pysma";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7KothJZkq2pZGDEvGoCoOvXUnVRMDihL3GXazIKI+cI=";
+    hash = "sha256-O5XXnifpx4WXGGamSW63mJtVYLixfMeZyD38wpEMX8Q=";
   };
 
   postPatch = ''
