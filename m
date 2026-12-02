From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flash-attn-4: 4.0.0.beta41 -> 4.0.0.beta42
Date: Wed, 02 Dec 2026 21:40:33 +0000
Message-ID: <596817.patch.935c8aceed02@nixpkgs.nixlore.dev>
In-Reply-To: <596817@nixpkgs.nixlore.dev>
References: <596817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596817/commits/935c8aceed02cd6590909550b677f1cfae153b27
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Dao-AILab/flash-attention/compare/fa4-v4.0.0.beta41...fa4-v4.0.0.beta42

Changelog: https://github.com/Dao-AILab/flash-attention/releases/tag/fa4-v4.0.0.beta42
---
 pkgs/development/python-modules/flash-attn-4/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flash-attn-4/default.nix b/pkgs/development/python-modules/flash-attn-4/default.nix
index 5cb43471f675..c3f7684fdcdf 100644
--- a/pkgs/development/python-modules/flash-attn-4/default.nix
+++ b/pkgs/development/python-modules/flash-attn-4/default.nix
@@ -21,14 +21,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "flash-attn-4";
-  version = "4.0.0.beta41";
+  version = "4.0.0.beta42";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Dao-AILab";
     repo = "flash-attention";
     tag = "fa4-v${finalAttrs.version}";
-    hash = "sha256-dxXHSLoBYY9OgdY6F8e7FsWdajj9mIygZ5rs0/8fdFA=";
+    hash = "sha256-jMjWIWuuJEw1NxlENkjtr2zwWnGGniiV1oniWEERaF0=";
   };
 
   # FA4 is a separate distribution shipped under flash_attn/cute/ with its own pyproject.toml.
