From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 64/69] python3.pkgs.slob: 0-unstable-20{20-06-26 -> 24-04-19}
Date: Sun, 28 Dec 2025 20:28:14 +0000
Message-ID: <474878.patch.70d3c783098e@nixpkgs.nixlore.dev>
In-Reply-To: <474878@nixpkgs.nixlore.dev>
References: <474878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474878/commits/70d3c783098e7a18b27ec8f0b21fd135df119815
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/slob/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/slob/default.nix b/pkgs/development/python-modules/slob/default.nix
index 22e6502a72cc..bab40f86f01b 100644
--- a/pkgs/development/python-modules/slob/default.nix
+++ b/pkgs/development/python-modules/slob/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage {
   pname = "slob";
-  version = "unstable-2020-06-26";
+  version = "0-unstable-2024-04-19";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "itkach";
     repo = "slob";
-    rev = "018588b59999c5c0eb42d6517fdb84036f3880cb";
-    hash = "sha256-8JMi4ekSblRUESgHJnUpyRttgMuDBD7924xaCS8sKQQ=";
+    rev = "c21d695707db7d2fe4ec7ec27a018bb7b0fcc209";
+    hash = "sha256-dy/EaRLx0LwMklk4h2eL8CsyvWN4swcJNs5cULmh46g=";
   };
 
   build-system = [
