From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lerobot: relax opencv dependency
Date: Tue, 03 Feb 2026 19:36:35 +0000
Message-ID: <486658.patch.b1aff48d36ba@nixpkgs.nixlore.dev>
In-Reply-To: <486658@nixpkgs.nixlore.dev>
References: <486658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486658/commits/b1aff48d36bacc85ff07c5ff70f9e3a526b634f0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lerobot/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/lerobot/default.nix b/pkgs/development/python-modules/lerobot/default.nix
index 675833d6ec06..4caebc2ea200 100644
--- a/pkgs/development/python-modules/lerobot/default.nix
+++ b/pkgs/development/python-modules/lerobot/default.nix
@@ -60,6 +60,7 @@ buildPythonPackage (finalAttrs: {
     "datasets"
     "draccus"
     "gymnasium"
+    "opencv"
     "rerun-sdk"
     "torch"
     "torchvision"
