From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ioc-scan: 3.1.0 -> 4.0.0
Date: Mon, 08 Dec 2025 00:48:01 +0000
Message-ID: <468837.patch.767979c8f2ac@nixpkgs.nixlore.dev>
In-Reply-To: <468837@nixpkgs.nixlore.dev>
References: <468837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468837/commits/767979c8f2ac6906507d8de785af84c34fe07cf0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/io/ioc-scan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/io/ioc-scan/package.nix b/pkgs/by-name/io/ioc-scan/package.nix
index 3101df017cd3..6639a95c34b2 100644
--- a/pkgs/by-name/io/ioc-scan/package.nix
+++ b/pkgs/by-name/io/ioc-scan/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "ioc-scan";
-  version = "3.1.0";
+  version = "4.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cisagov";
     repo = "ioc-scanner";
     tag = "v${version}";
-    hash = "sha256-Mo3J744WwWPoTdWeAKFLVD3rh/ZKOHbnfinMeC2Qqfo=";
+    hash = "sha256-oqXK98Im6OVItjSF8NCrGroE3w3k7QFzqpC2EEpa7N0=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
