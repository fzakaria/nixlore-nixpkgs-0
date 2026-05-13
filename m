From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] python3Packages.torch: remove runtime requirement on ninja
Date: Wed, 13 May 2026 21:23:50 +0000
Message-ID: <519925.patch.a2c0782bcf37@nixpkgs.nixlore.dev>
In-Reply-To: <519925@nixpkgs.nixlore.dev>
References: <519925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519925/commits/a2c0782bcf3727cdc2b62440413d648c62e35168
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro Jäckel <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/torch/source/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index e85a9d2cce28..1936a0c89abd 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -598,7 +598,6 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
     hypothesis
     jinja2
     networkx
-    ninja
     packaging
     psutil
     pyyaml
