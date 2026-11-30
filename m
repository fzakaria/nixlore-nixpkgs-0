From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiosonos: 0.4.0 -> 0.5.2
Date: Mon, 30 Nov 2026 21:00:36 +0000
Message-ID: <595793.patch.f7183a64f223@nixpkgs.nixlore.dev>
In-Reply-To: <595793@nixpkgs.nixlore.dev>
References: <595793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595793/commits/f7183a64f223f3eddfa6baf527dad479c0893951
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiosonos/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiosonos/default.nix b/pkgs/development/python-modules/aiosonos/default.nix
index 5b1405cbe6fd..c846f24248aa 100644
--- a/pkgs/development/python-modules/aiosonos/default.nix
+++ b/pkgs/development/python-modules/aiosonos/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiosonos";
-  version = "0.4.0";
+  version = "0.5.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "aiosonos";
     tag = finalAttrs.version;
-    hash = "sha256-ovZeLJRKVck1gv8vkph6k1cAK0XDdq/Idpb1z6K4O+k=";
+    hash = "sha256-4gF0Q4736h6K2yHFxkZwKLV63zqb7xIjjxYFCpc4+4Y=";
   };
 
   build-system = [ setuptools ];
