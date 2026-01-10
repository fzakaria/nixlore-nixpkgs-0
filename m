From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hpccm: 25.9.0 -> 26.1.0
Date: Sat, 10 Jan 2026 00:58:25 +0000
Message-ID: <478588.patch.9eb880d3204d@nixpkgs.nixlore.dev>
In-Reply-To: <478588@nixpkgs.nixlore.dev>
References: <478588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478588/commits/9eb880d3204d83ee74885a99e6c3c26d704caecb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hpccm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hpccm/default.nix b/pkgs/development/python-modules/hpccm/default.nix
index 2970e654c3f3..925690b9f6ed 100644
--- a/pkgs/development/python-modules/hpccm/default.nix
+++ b/pkgs/development/python-modules/hpccm/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "hpccm";
-  version = "25.9.0";
+  version = "26.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "hpc-container-maker";
     tag = "v${version}";
-    hash = "sha256-/R1GieioesZmVt2Dh5WmOZn8Vv4qgin2WsPI3jpZYtA=";
+    hash = "sha256-ITmq031/I4nKU4te9hio/H03Kz1IAfqTejDWUfsGL+g=";
   };
 
   build-system = [ setuptools ];
