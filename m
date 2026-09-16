From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.aiosmtplib: enable __structuredAttrs
Date: Wed, 16 Sep 2026 14:04:25 +0000
Message-ID: <563909.patch.dda64d5a878b@nixpkgs.nixlore.dev>
In-Reply-To: <563909@nixpkgs.nixlore.dev>
References: <563909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563909/commits/dda64d5a878b186992fd036b348f6929b7f3ba23
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiosmtplib/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/aiosmtplib/default.nix b/pkgs/development/python-modules/aiosmtplib/default.nix
index 774f8f588672..c0ed7578eaf0 100644
--- a/pkgs/development/python-modules/aiosmtplib/default.nix
+++ b/pkgs/development/python-modules/aiosmtplib/default.nix
@@ -18,6 +18,7 @@ buildPythonPackage (finalAttrs: {
   pname = "aiosmtplib";
   version = "5.1.3";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "cole";
