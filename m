From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.stable-baselines3: add missing dependency tensorboard
Date: Sat, 04 Jul 2026 23:56:04 +0000
Message-ID: <538536.patch.a02c3ddc5e3d@nixpkgs.nixlore.dev>
In-Reply-To: <538536@nixpkgs.nixlore.dev>
References: <538536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538536/commits/a02c3ddc5e3d2ecc88979fa39695d8c4ea266f06
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stable-baselines3/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/stable-baselines3/default.nix b/pkgs/development/python-modules/stable-baselines3/default.nix
index d4e72d1ee173..7e7a1f927219 100644
--- a/pkgs/development/python-modules/stable-baselines3/default.nix
+++ b/pkgs/development/python-modules/stable-baselines3/default.nix
@@ -19,6 +19,7 @@
   ale-py,
   pytestCheckHook,
   rich,
+  tensorboard,
   tqdm,
 }:
 buildPythonPackage (finalAttrs: {
@@ -52,6 +53,7 @@ buildPythonPackage (finalAttrs: {
     ale-py
     pytestCheckHook
     rich
+    tensorboard
     tqdm
   ];
 
