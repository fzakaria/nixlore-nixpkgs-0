From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oelint-adv: 9.14.0 -> 9.14.1
Date: Wed, 02 Dec 2026 14:43:43 +0000
Message-ID: <596652.patch.06182e24e304@nixpkgs.nixlore.dev>
In-Reply-To: <596652@nixpkgs.nixlore.dev>
References: <596652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596652/commits/06182e24e304a960556858e6f54967924675ce26
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The srcurifile rule now reports at the first fetcher and expands
variables.

Changelog: https://github.com/priv-kweihmann/oelint-adv/releases/tag/9.14.1
Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit f86a91f6296f745691f0cd5ccf52045a5ce1fba4)
---
 pkgs/by-name/oe/oelint-adv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oe/oelint-adv/package.nix b/pkgs/by-name/oe/oelint-adv/package.nix
index 006c6f3bd1d6..233d49feecf8 100644
--- a/pkgs/by-name/oe/oelint-adv/package.nix
+++ b/pkgs/by-name/oe/oelint-adv/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "oelint-adv";
-  version = "9.14.0";
+  version = "9.14.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "priv-kweihmann";
     repo = "oelint-adv";
     tag = finalAttrs.version;
-    hash = "sha256-5D0TAFXN6A/1xxnESW7c1qHi5QvQ9QZjJbPWuw+wwjQ=";
+    hash = "sha256-fwiQLyedgvht9GEDJRl5EHXhAE0yqI+TNfb0E05Mpgc=";
   };
 
   postPatch = ''
