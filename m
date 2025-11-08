From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lerobot: relax av dependency
Date: Sat, 08 Nov 2025 22:57:50 +0000
Message-ID: <459894.patch.70bf527a7bb3@nixpkgs.nixlore.dev>
In-Reply-To: <459894@nixpkgs.nixlore.dev>
References: <459894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459894/commits/70bf527a7bb32cec8a7809d633865bda091b067c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lerobot/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/lerobot/default.nix b/pkgs/development/python-modules/lerobot/default.nix
index 6111f49275a0..a49cb26b1ec1 100644
--- a/pkgs/development/python-modules/lerobot/default.nix
+++ b/pkgs/development/python-modules/lerobot/default.nix
@@ -66,6 +66,7 @@ buildPythonPackage rec {
   dontUseCmakeConfigure = true;
 
   pythonRelaxDeps = [
+    "av"
     "datasets"
     "draccus"
     "gymnasium"
