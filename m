From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python3Packages.dm-haiku: enable __structuredAttrs
Date: Thu, 30 Jul 2026 12:23:49 +0000
Message-ID: <547383.patch.208daf9c9375@nixpkgs.nixlore.dev>
In-Reply-To: <547383@nixpkgs.nixlore.dev>
References: <547383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547383/commits/208daf9c9375729b9451f0e58b2ff07895cf813a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dm-haiku/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/dm-haiku/default.nix b/pkgs/development/python-modules/dm-haiku/default.nix
index e1632506ba8d..b04ba7c48d49 100644
--- a/pkgs/development/python-modules/dm-haiku/default.nix
+++ b/pkgs/development/python-modules/dm-haiku/default.nix
@@ -37,6 +37,7 @@ buildPythonPackage (finalAttrs: {
   pname = "dm-haiku";
   version = "0.0.16";
   pyproject = true;
+  __srtructuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "deepmind";
