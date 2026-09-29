From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hidapitester: 0.6 -> 0.7
Date: Tue, 29 Sep 2026 11:23:06 +0000
Message-ID: <568224.patch.f77b67a611ad@nixpkgs.nixlore.dev>
In-Reply-To: <568224@nixpkgs.nixlore.dev>
References: <568224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568224/commits/f77b67a611ad1b34a486b02ea749a6995e7223d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hidapitester/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/hidapitester/package.nix b/pkgs/by-name/hi/hidapitester/package.nix
index da8a58e7520a..22ed966da384 100644
--- a/pkgs/by-name/hi/hidapitester/package.nix
+++ b/pkgs/by-name/hi/hidapitester/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hidapitester";
-  version = "0.6";
+  version = "0.7";
 
   src = fetchFromGitHub {
     owner = "todbot";
     repo = "hidapitester";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WqyAaoiiuHbLAgfGpl4M3AHyWFl8KPGA/OaO2E/uix0=";
+    hash = "sha256-tnPKCSDhoCFUUHAWQrm7lytsMEnKmTkPaaKXJoEVuts=";
   };
 
   postUnpack = ''
