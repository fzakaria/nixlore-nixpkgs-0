From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python314Packages.pytorch-ignite: 0.5.4 -> 0.5.5
Date: Tue, 17 Nov 2026 22:32:40 +0000
Message-ID: <589664.patch.737815726f1f@nixpkgs.nixlore.dev>
In-Reply-To: <589664@nixpkgs.nixlore.dev>
References: <589664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589664/commits/737815726f1f2477fa775c2c952bc9d6a6914dea
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytorch-ignite/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytorch-ignite/default.nix b/pkgs/development/python-modules/pytorch-ignite/default.nix
index 17e5edd50199..d00e3d225a10 100644
--- a/pkgs/development/python-modules/pytorch-ignite/default.nix
+++ b/pkgs/development/python-modules/pytorch-ignite/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pytorch-ignite";
-  version = "0.5.4";
+  version = "0.5.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pytorch";
     repo = "ignite";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-taf1T5zSX436Bn2qLL8ba/fXyFtu51uOvYcWerpEQ1E=";
+    hash = "sha256-ifbff0V+5tBkt2r/D4kZs6jpIDxijyboFCfdjeuIhq4=";
   };
 
   build-system = [ hatchling ];
