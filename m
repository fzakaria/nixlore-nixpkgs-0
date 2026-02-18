From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scheduler: 0.8.8 -> 0.8.11
Date: Wed, 18 Feb 2026 17:00:55 +0000
Message-ID: <491814.patch.25cfe5a024de@nixpkgs.nixlore.dev>
In-Reply-To: <491814@nixpkgs.nixlore.dev>
References: <491814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491814/commits/25cfe5a024defe87761162c9371ab3623de689cb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scheduler/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scheduler/default.nix b/pkgs/development/python-modules/scheduler/default.nix
index 493d59fdc591..af14bdc9214b 100644
--- a/pkgs/development/python-modules/scheduler/default.nix
+++ b/pkgs/development/python-modules/scheduler/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "scheduler";
-  version = "0.8.8";
+  version = "0.8.11";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-RXWhLNJp5OSJZAmDb9kRVgy2P7djQ2DuYqovpOxJX/0=";
+    hash = "sha256-siNKBpRIphervFEbnhj0jE3rPc2dzFFyHZyQ7ylDtyo=";
   };
 
   nativeBuildInputs = [
