From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.opower: 0.22.3 -> 0.22.4
Date: Wed, 28 Oct 2026 19:26:26 +0000
Message-ID: <580205.patch.2d0fa6a85889@nixpkgs.nixlore.dev>
In-Reply-To: <580205@nixpkgs.nixlore.dev>
References: <580205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580205/commits/2d0fa6a858898dda61df8f0a5361d1a4200a7fb4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/opower/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/opower/default.nix b/pkgs/development/python-modules/opower/default.nix
index 2701c38e138e..fbc5c641314b 100644
--- a/pkgs/development/python-modules/opower/default.nix
+++ b/pkgs/development/python-modules/opower/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "opower";
-  version = "0.22.3";
+  version = "0.22.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tronikos";
     repo = "opower";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-L33vLQh0zvQq2k46mzlLAYtZ4ntmOaOZkAu7+QEbY0E=";
+    hash = "sha256-czBgk7Qi6Xn5DKwm1e9xm2F4m0wjJR4tGpwcXc7Wa9Q=";
   };
 
   build-system = [ setuptools ];
