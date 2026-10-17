From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tesla-fleet-api: 1.17.3 -> 1.18.0
Date: Sat, 17 Oct 2026 12:11:08 +0000
Message-ID: <575226.patch.e7012424fb37@nixpkgs.nixlore.dev>
In-Reply-To: <575226@nixpkgs.nixlore.dev>
References: <575226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575226/commits/e7012424fb376ceb2d1f995549e767c8c5b08800
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tesla-fleet-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tesla-fleet-api/default.nix b/pkgs/development/python-modules/tesla-fleet-api/default.nix
index a9f1a0265e59..35923b52c7e8 100644
--- a/pkgs/development/python-modules/tesla-fleet-api/default.nix
+++ b/pkgs/development/python-modules/tesla-fleet-api/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tesla-fleet-api";
-  version = "1.17.3";
+  version = "1.18.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Teslemetry";
     repo = "python-tesla-fleet-api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EtnmGkVUHLA7Bvv/kU47ja0RRl3y4x7xFe7oJ8mdjnI=";
+    hash = "sha256-MsFLTJpNmT6CcT64bYcUn0rRS6EDW4/hAZv1vexSrCk=";
   };
 
   build-system = [ setuptools ];
