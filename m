From: "ash" <x-hv2j5m@keysmash.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scramp: update src to reflect upstream move to Codeberg
Date: Sun, 08 Mar 2026 17:00:31 +0000
Message-ID: <497952.patch.83b4d3a1e664@nixpkgs.nixlore.dev>
In-Reply-To: <497952@nixpkgs.nixlore.dev>
References: <497952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497952/commits/83b4d3a1e66426038ce99a577185c39f34b5ee4d
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/tlocke/scramp/commit/f4f6f3a1540a572cca9fb9823ec874a47e0916b7
---
 pkgs/development/python-modules/scramp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scramp/default.nix b/pkgs/development/python-modules/scramp/default.nix
index a131bfd7dcb5..e80c90165a17 100644
--- a/pkgs/development/python-modules/scramp/default.nix
+++ b/pkgs/development/python-modules/scramp/default.nix
@@ -2,7 +2,7 @@
   lib,
   asn1crypto,
   buildPythonPackage,
-  fetchFromGitHub,
+  fetchFromCodeberg,
   hatchling,
   pytest-mock,
   pytestCheckHook,
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   version = "1.4.5";
   pyproject = true;
 
-  src = fetchFromGitHub {
+  src = fetchFromCodeberg {
     owner = "tlocke";
     repo = "scramp";
     rev = version;
