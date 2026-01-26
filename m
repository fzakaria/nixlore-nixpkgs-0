From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python313Packages.container-inspector: 33.0.1 -> 33.1.0
Date: Mon, 26 Jan 2026 11:58:21 +0000
Message-ID: <483963.patch.67696b093951@nixpkgs.nixlore.dev>
In-Reply-To: <483963@nixpkgs.nixlore.dev>
References: <483963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483963/commits/67696b0939517537d71db6e4037c20cd9d494290
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nexB/container-inspector/releases/tag/v33.1.0
---
 .../python-modules/container-inspector/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/container-inspector/default.nix b/pkgs/development/python-modules/container-inspector/default.nix
index 31e4b94387b1..8493b777ecd5 100644
--- a/pkgs/development/python-modules/container-inspector/default.nix
+++ b/pkgs/development/python-modules/container-inspector/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "container-inspector";
-  version = "33.0.1";
+  version = "33.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nexB";
     repo = "container-inspector";
     tag = "v${version}";
-    hash = "sha256-bXJ4UIDVhiU0DurEeRiyLlSUrNRgwoMqAxXxGb/CcJs=";
+    hash = "sha256-uwfqPh4e5zNO0K5rKZ2pxgOkX/KF9pzCsKdYbQuw9MA=";
   };
 
   dontConfigure = true;
