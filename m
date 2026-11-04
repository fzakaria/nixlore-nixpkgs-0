From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.esp-pylib: 1.2.0 -> 1.2.1
Date: Wed, 04 Nov 2026 12:14:03 +0000
Message-ID: <583170.patch.63f5f379e2bb@nixpkgs.nixlore.dev>
In-Reply-To: <583170@nixpkgs.nixlore.dev>
References: <583170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583170/commits/63f5f379e2bbf45791629d0954329a942a6b0504
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/esp-pylib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/esp-pylib/default.nix b/pkgs/development/python-modules/esp-pylib/default.nix
index f15d9bb786aa..443420df0b56 100644
--- a/pkgs/development/python-modules/esp-pylib/default.nix
+++ b/pkgs/development/python-modules/esp-pylib/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "esp-pylib";
-  version = "1.2.0";
+  version = "1.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "espressif";
     repo = "esp-pylib";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wj9Enkaxj6LlNfJlmditKFZ8lKfVq9SbQg8f5xIyXP8=";
+    hash = "sha256-TsICch+nrWgQdzlNJjPEpvsGn+OuFxhgOAUHdAxNNYw=";
   };
 
   build-system = [ setuptools ];
