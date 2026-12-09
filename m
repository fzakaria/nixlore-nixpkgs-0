From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flash-attn-4: 4.0.0.beta42 -> 4.0.0.beta43
Date: Wed, 09 Dec 2026 13:44:39 +0000
Message-ID: <599836.patch.b3babcab6dd0@nixpkgs.nixlore.dev>
In-Reply-To: <599836@nixpkgs.nixlore.dev>
References: <599836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599836/commits/b3babcab6dd0de568e73273c47accb69217f07d4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Dao-AILab/flash-attention/compare/fa4-v4.0.0.beta42...fa4-v4.0.0.beta43

Changelog: https://github.com/Dao-AILab/flash-attention/releases/tag/fa4-v4.0.0.beta43
---
 pkgs/development/python-modules/flash-attn-4/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flash-attn-4/default.nix b/pkgs/development/python-modules/flash-attn-4/default.nix
index c3f7684fdcdf..9b4d9f5afb24 100644
--- a/pkgs/development/python-modules/flash-attn-4/default.nix
+++ b/pkgs/development/python-modules/flash-attn-4/default.nix
@@ -21,14 +21,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "flash-attn-4";
-  version = "4.0.0.beta42";
+  version = "4.0.0.beta43";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Dao-AILab";
     repo = "flash-attention";
     tag = "fa4-v${finalAttrs.version}";
-    hash = "sha256-jMjWIWuuJEw1NxlENkjtr2zwWnGGniiV1oniWEERaF0=";
+    hash = "sha256-M4zj45f6r1dMhkBeCdKyAekmebsEURJUzOT/iWzgDZA=";
   };
 
   # FA4 is a separate distribution shipped under flash_attn/cute/ with its own pyproject.toml.
