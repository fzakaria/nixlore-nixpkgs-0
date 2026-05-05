From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pykdebugparser: 1.2.7 -> 1.2.8
Date: Tue, 05 May 2026 16:03:00 +0000
Message-ID: <516926.patch.e579d82eb814@nixpkgs.nixlore.dev>
In-Reply-To: <516926@nixpkgs.nixlore.dev>
References: <516926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516926/commits/e579d82eb814dac053077978df4714d9c7e0d6f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pykdebugparser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pykdebugparser/default.nix b/pkgs/development/python-modules/pykdebugparser/default.nix
index d4bf97311283..52f89a985ebe 100644
--- a/pkgs/development/python-modules/pykdebugparser/default.nix
+++ b/pkgs/development/python-modules/pykdebugparser/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "pykdebugparser";
-  version = "1.2.7";
+  version = "1.2.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "matan1008";
     repo = "pykdebugparser";
     tag = "v${version}";
-    hash = "sha256-V6WyFsPcjiBUJ+Amc3xk0GwdHzwakRizB/dPnSXT6vo=";
+    hash = "sha256-/uBhimzcQm16npPbmcs0k6lXcaMFlueZct/sGHEMSmw=";
   };
 
   build-system = [ setuptools ];
