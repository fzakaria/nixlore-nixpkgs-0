From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gotenberg-client: 1.1.0 -> 1.2.0
Date: Sun, 15 Nov 2026 16:55:23 +0000
Message-ID: <588666.patch.4dc4b13f93fd@nixpkgs.nixlore.dev>
In-Reply-To: <588666@nixpkgs.nixlore.dev>
References: <588666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588666/commits/4dc4b13f93fd6ecbc51ee1c95ced20bc2cf79b69
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gotenberg-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gotenberg-client/default.nix b/pkgs/development/python-modules/gotenberg-client/default.nix
index 2c7ecea6fa1c..ddac0839f7ec 100644
--- a/pkgs/development/python-modules/gotenberg-client/default.nix
+++ b/pkgs/development/python-modules/gotenberg-client/default.nix
@@ -12,14 +12,14 @@
 }:
 buildPythonPackage rec {
   pname = "gotenberg-client";
-  version = "1.1.0";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "stumpylog";
     repo = "gotenberg-client";
     tag = version;
-    hash = "sha256-gCwcNEAgNMp9cIPonNfJRX5PBNCYpp54Fi0HDR1Wks8=";
+    hash = "sha256-VfJ6fA2/prv2guPT6XFm+EKg9Mp36TXBsdfgydlQJTA=";
   };
 
   build-system = [ hatchling ];
