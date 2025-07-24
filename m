From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.napalm-ros: add python313 support
Date: Thu, 24 Jul 2025 18:46:47 +0000
Message-ID: <428128.patch.9beb04d0b900@nixpkgs.nixlore.dev>
In-Reply-To: <428128@nixpkgs.nixlore.dev>
References: <428128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428128/commits/9beb04d0b900e5312bb4d8694f104b8f52fc7472
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/napalm/ros.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/napalm/ros.nix b/pkgs/development/python-modules/napalm/ros.nix
index 6b37f5437995..080766099cf6 100644
--- a/pkgs/development/python-modules/napalm/ros.nix
+++ b/pkgs/development/python-modules/napalm/ros.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "1.2.6";
   pyproject = true;
 
-  disabled = pythonAtLeast "3.13";
-
   src = fetchFromGitHub {
     owner = "napalm-automation-community";
     repo = "napalm-ros";
