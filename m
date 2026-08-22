From: "Scott R. Parish" <srparish@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmux: 0.64.10 -> 0.64.22
Date: Sat, 22 Aug 2026 04:43:06 +0000
Message-ID: <555291.patch.f08e8443a5fd@nixpkgs.nixlore.dev>
In-Reply-To: <555291@nixpkgs.nixlore.dev>
References: <555291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555291/commits/f08e8443a5fd8f8b7bcfcfc02b2c7a108b77b4a5
X-GitHub-Login: srp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (gpt-5.6-terra)
---
 pkgs/by-name/cm/cmux/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cm/cmux/package.nix b/pkgs/by-name/cm/cmux/package.nix
index a650a3dee942..de4bd7904946 100644
--- a/pkgs/by-name/cm/cmux/package.nix
+++ b/pkgs/by-name/cm/cmux/package.nix
@@ -9,14 +9,14 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "cmux";
-  version = "0.64.10";
+  version = "0.64.22";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchurl {
     url = "https://github.com/manaflow-ai/cmux/releases/download/v${finalAttrs.version}/cmux-macos.dmg";
-    hash = "sha256-+MKcMChZTFiDF482mVIh6mzeyKghDMV9gLA+6BjamXw=";
+    hash = "sha256-/RSNujUZ/n0wiEQInOTQYrF3ObpkViPwWPZ6ZHmM6iU=";
   };
 
   # -snld prevents "ERROR: Dangerous symbolic link path was ignored"
