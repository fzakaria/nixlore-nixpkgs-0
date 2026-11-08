From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/59] python3Packages.nvidia-dali: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:22:45 +0000
Message-ID: <584769.patch.1e8263a7fbb1@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/1e8263a7fbb19b8a993416475ef6944cc3b51890
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nvidia-dali/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/nvidia-dali/default.nix b/pkgs/development/python-modules/nvidia-dali/default.nix
index 89c2d56bb88e..4b709d8b9570 100644
--- a/pkgs/development/python-modules/nvidia-dali/default.nix
+++ b/pkgs/development/python-modules/nvidia-dali/default.nix
@@ -30,7 +30,6 @@ buildPythonPackage (finalAttrs: {
   pname = "nvidia-dali";
   inherit (dali) version src patches;
   pyproject = true;
-  __structuredAttrs = true;
 
   postPatch =
     # Replaces the submodules of the header-only libraries with Nixpkgs', as for the C++ libraries.
