From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.datalab-platform: 1.2.1 -> 1.2.2
Date: Wed, 05 Aug 2026 17:27:58 +0000
Message-ID: <549602.patch.451b408dd6bf@nixpkgs.nixlore.dev>
In-Reply-To: <549602@nixpkgs.nixlore.dev>
References: <549602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549602/commits/451b408dd6bf58b8a05e0e3cfefb5348b12df21c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datalab-platform/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/datalab-platform/default.nix b/pkgs/development/python-modules/datalab-platform/default.nix
index f4012144743d..0c6d7302a28a 100644
--- a/pkgs/development/python-modules/datalab-platform/default.nix
+++ b/pkgs/development/python-modules/datalab-platform/default.nix
@@ -53,7 +53,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "datalab-platform";
-  version = "1.2.1";
+  version = "1.2.2";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -61,7 +61,7 @@ buildPythonPackage (finalAttrs: {
     owner = "DataLab-Platform";
     repo = "DataLab";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rJDA5qYv2LYMyrckxNy63Gqn8HYU62qG0OAioztKGtA=";
+    hash = "sha256-c9ze/Qw6FZ78JEkoQzJSESf/0tWvbL9wHuE2xlzKlv8=";
   };
 
   # NOTE: DataLab is compatible with qt6, but it's apparently not perfect as
