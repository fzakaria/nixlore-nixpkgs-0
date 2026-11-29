From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-nest-sdm: 9.2.1 -> 9.2.3
Date: Sun, 29 Nov 2026 22:41:03 +0000
Message-ID: <595262.patch.db61020b4d71@nixpkgs.nixlore.dev>
In-Reply-To: <595262@nixpkgs.nixlore.dev>
References: <595262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595262/commits/db61020b4d719bca92fe8529a733d0119ad23805
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/google-nest-sdm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-nest-sdm/default.nix b/pkgs/development/python-modules/google-nest-sdm/default.nix
index f3dd373fa161..f1943cb1bbb1 100644
--- a/pkgs/development/python-modules/google-nest-sdm/default.nix
+++ b/pkgs/development/python-modules/google-nest-sdm/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "google-nest-sdm";
-  version = "9.2.1";
+  version = "9.2.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "allenporter";
     repo = "python-google-nest-sdm";
     tag = finalAttrs.version;
-    hash = "sha256-cFTcLWHHSJOEvpx9YwKZ1FW87P4VvvNTO3j3b0F5y1M=";
+    hash = "sha256-AQ8E2HS/QWI8kp1paXlwX96uYKiswcRpujqendekd1w=";
   };
 
   build-system = [ setuptools ];
