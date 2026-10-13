From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.py-nymta: 0.4.1 -> 0.4.2
Date: Tue, 13 Oct 2026 09:47:43 +0000
Message-ID: <573547.patch.9f5250ac6bb2@nixpkgs.nixlore.dev>
In-Reply-To: <573547@nixpkgs.nixlore.dev>
References: <573547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573547/commits/9f5250ac6bb243b78e96e48232ddbce7cbff0790
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-nymta/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py-nymta/default.nix b/pkgs/development/python-modules/py-nymta/default.nix
index 147c4ab45ba3..8024a9409fe0 100644
--- a/pkgs/development/python-modules/py-nymta/default.nix
+++ b/pkgs/development/python-modules/py-nymta/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "py-nymta";
-  version = "0.4.1";
+  version = "0.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "OnFreund";
     repo = "py-nymta";
     tag = finalAttrs.version;
-    hash = "sha256-K7GJ8UsUjgdlzQ0AWhVN3dIJMWpRy82L2kp0m03A+tE=";
+    hash = "sha256-PnjQhqV2PuQeGPasu9BiicXT49Pounh8Ry/BpJyg1Bo=";
   };
 
   build-system = [ setuptools ];
