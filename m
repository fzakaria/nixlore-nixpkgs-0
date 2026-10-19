From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] durdraw: 0.30.1 -> 0.31.0
Date: Mon, 19 Oct 2026 08:15:38 +0000
Message-ID: <575876.patch.d2e50b4956f2@nixpkgs.nixlore.dev>
In-Reply-To: <575876@nixpkgs.nixlore.dev>
References: <575876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575876/commits/d2e50b4956f20fce876787fa301915c9df51d553
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/durdraw/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/du/durdraw/package.nix b/pkgs/by-name/du/durdraw/package.nix
index 8e6dc24fe239..9ba1d150b771 100644
--- a/pkgs/by-name/du/durdraw/package.nix
+++ b/pkgs/by-name/du/durdraw/package.nix
@@ -11,7 +11,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "durdraw";
-  version = "0.30.1";
+  version = "0.31.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -19,7 +19,7 @@ python3Packages.buildPythonApplication rec {
     owner = "durdraw";
     repo = "durdraw";
     tag = version;
-    hash = "sha256-kiSqjULJqpz4mGTXfvM0R4N/YNvnG8OPz83QJMqKSXQ=";
+    hash = "sha256-jbyCmqCIWAxirKciqeHMvVcvJKEcKNHHkHHrcEXak7M=";
   };
 
   build-system = with python3Packages; [ setuptools ];
