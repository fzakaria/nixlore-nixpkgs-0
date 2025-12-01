From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.injector: 0.22.0 -> 0.24.0
Date: Mon, 01 Dec 2025 11:22:43 +0000
Message-ID: <466783.patch.bfa6f5fb569e@nixpkgs.nixlore.dev>
In-Reply-To: <466783@nixpkgs.nixlore.dev>
References: <466783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466783/commits/bfa6f5fb569e0da598ab8153fbe8b6cfdb66df2b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/injector/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/injector/default.nix b/pkgs/development/python-modules/injector/default.nix
index 0eda9e9e6bde..94cec6a35d79 100644
--- a/pkgs/development/python-modules/injector/default.nix
+++ b/pkgs/development/python-modules/injector/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "injector";
-  version = "0.22.0";
+  version = "0.24.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "python-injector";
     repo = "injector";
     tag = version;
-    hash = "sha256-FRO/stQDTa4W1f6mLPDCJslYFfIvgS0EgoEhuh0rxwA=";
+    hash = "sha256-Pv+3D2eyZiposXMsfhVniGNvlNGb3xSZfjIQBLMcbLA=";
   };
 
   propagatedBuildInputs = lib.optionals (pythonOlder "3.9") [ typing-extensions ];
