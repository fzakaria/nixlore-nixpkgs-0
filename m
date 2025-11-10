From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiohomematic: 2026.1.38 -> 2026.1.40
Date: Mon, 10 Nov 2025 04:06:10 +0000
Message-ID: <460244.patch.52160b0b715a@nixpkgs.nixlore.dev>
In-Reply-To: <460244@nixpkgs.nixlore.dev>
References: <460244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460244/commits/52160b0b715a34f41ed11507492ee871c339db61
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiohomematic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiohomematic/default.nix b/pkgs/development/python-modules/aiohomematic/default.nix
index ed80ce2ada10..671c13266b84 100644
--- a/pkgs/development/python-modules/aiohomematic/default.nix
+++ b/pkgs/development/python-modules/aiohomematic/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "aiohomematic";
-  version = "2026.1.38";
+  version = "2026.1.40";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SukramJ";
     repo = "aiohomematic";
     tag = version;
-    hash = "sha256-2Rf6WRMs/m55/kdq7yEmLkf4ptlOhfyRnvNT4XqelPs=";
+    hash = "sha256-vA5/oQ+iZUsO4NM4jl0ByAj1O6PCx8wZ+51vbr98p2o=";
   };
 
   build-system = [ setuptools ];
