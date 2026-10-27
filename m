From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysignalr: 1.3.2 -> 1.3.3
Date: Tue, 27 Oct 2026 02:04:46 +0000
Message-ID: <579487.patch.d9391060571d@nixpkgs.nixlore.dev>
In-Reply-To: <579487@nixpkgs.nixlore.dev>
References: <579487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579487/commits/d9391060571d81aff9c6f22f16d9342b099d7730
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysignalr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysignalr/default.nix b/pkgs/development/python-modules/pysignalr/default.nix
index b9e28e11d7e9..b7c073f94527 100644
--- a/pkgs/development/python-modules/pysignalr/default.nix
+++ b/pkgs/development/python-modules/pysignalr/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "pysignalr";
-  version = "1.3.2";
+  version = "1.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "baking-bad";
     repo = "pysignalr";
     tag = version;
-    hash = "sha256-/Wa2ZeIuvF/4hM79N0rL0DxrBV60BM8/4uvV6ma79Xk=";
+    hash = "sha256-z6jo9ky3WF4jjHZejLIDv1OXL5SZ14srefy7/c7NQNA=";
   };
 
   build-system = [ hatchling ];
