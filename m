From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.caio: 0.10.1 -> 0.10.2
Date: Wed, 08 Jul 2026 09:42:55 +0000
Message-ID: <539530.patch.8edb81c30914@nixpkgs.nixlore.dev>
In-Reply-To: <539530@nixpkgs.nixlore.dev>
References: <539530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539530/commits/8edb81c309141f5640c4b824a17a6c6eb88e2a57
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/caio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/caio/default.nix b/pkgs/development/python-modules/caio/default.nix
index 897dbf76fee8..b56cf5f4f9b4 100644
--- a/pkgs/development/python-modules/caio/default.nix
+++ b/pkgs/development/python-modules/caio/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "caio";
-  version = "0.10.1";
+  version = "0.10.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mosquito";
     repo = "caio";
     tag = finalAttrs.version;
-    hash = "sha256-IeyksrYpLMc9PJjpYeaOgLx26CeVMoR/3r2RX66ucDs=";
+    hash = "sha256-NnE5f+HepIjao7TL9XFgw9jqGeJSRn55iSt1WWtgeiw=";
   };
 
   build-system = [ setuptools ];
