From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysodium: 0.7.18 -> 0.7.19
Date: Thu, 29 Oct 2026 19:16:17 +0000
Message-ID: <580641.patch.8d0870c473d6@nixpkgs.nixlore.dev>
In-Reply-To: <580641@nixpkgs.nixlore.dev>
References: <580641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580641/commits/8d0870c473d6b346d3be52a99cee282f6ee17f03
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysodium/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysodium/default.nix b/pkgs/development/python-modules/pysodium/default.nix
index 6d0213e83481..5fa6d2acb551 100644
--- a/pkgs/development/python-modules/pysodium/default.nix
+++ b/pkgs/development/python-modules/pysodium/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pysodium";
-  version = "0.7.18";
+  version = "0.7.19";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "stef";
     repo = "pysodium";
     tag = "v${version}";
-    hash = "sha256-F2215AAI8UIvn6UbaJ/YxI4ZolCzlwY6nS5IafTs+i4=";
+    hash = "sha256-+RW6V3KriuaWP8aq7CChk6+qqHOctHaECaWZ8Vyudr8=";
   };
 
   postPatch =
