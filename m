From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] durdraw: 0.31.0 -> 0.31.1
Date: Sun, 01 Nov 2026 06:50:34 +0000
Message-ID: <581664.patch.97f5481354e1@nixpkgs.nixlore.dev>
In-Reply-To: <581664@nixpkgs.nixlore.dev>
References: <581664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581664/commits/97f5481354e191003ef8d1e9e0fe2fea4b6a8552
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/durdraw/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/du/durdraw/package.nix b/pkgs/by-name/du/durdraw/package.nix
index 9ba1d150b771..de832c40cd55 100644
--- a/pkgs/by-name/du/durdraw/package.nix
+++ b/pkgs/by-name/du/durdraw/package.nix
@@ -11,7 +11,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "durdraw";
-  version = "0.31.0";
+  version = "0.31.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -19,7 +19,7 @@ python3Packages.buildPythonApplication rec {
     owner = "durdraw";
     repo = "durdraw";
     tag = version;
-    hash = "sha256-jbyCmqCIWAxirKciqeHMvVcvJKEcKNHHkHHrcEXak7M=";
+    hash = "sha256-aOLpRFxguxZpeV1MkPQzposknDion3Np+izIsYVBcSA=";
   };
 
   build-system = with python3Packages; [ setuptools ];
