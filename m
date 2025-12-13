From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] python3Packages.velbus-aio: 2026.1.1 -> 2026.1.3
Date: Sat, 13 Dec 2025 22:10:19 +0000
Message-ID: <470554.patch.754529213177@nixpkgs.nixlore.dev>
In-Reply-To: <470554@nixpkgs.nixlore.dev>
References: <470554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470554/commits/7545292131777fb2d8f18cdbc3c15d70c6bfb58a
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Cereal2nd/velbus-aio/releases/tag/2026.1.3

This commit was automatically generated using update-python-libraries.
---
 pkgs/development/python-modules/velbus-aio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/velbus-aio/default.nix b/pkgs/development/python-modules/velbus-aio/default.nix
index 72b74ddf84fe..b76bbc2f57f3 100644
--- a/pkgs/development/python-modules/velbus-aio/default.nix
+++ b/pkgs/development/python-modules/velbus-aio/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "velbus-aio";
-  version = "2026.1.1";
+  version = "2026.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Cereal2nd";
     repo = "velbus-aio";
     tag = version;
-    hash = "sha256-zUxY/AhgUJrcaXf0sQp+1rB/jVRncqrqHWfW8ppNu8Y=";
+    hash = "sha256-TyKRziQf897FVqA0IT/zPLf3NkSeYq03rzdzRgE73T4=";
     fetchSubmodules = true;
   };
 
