From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] python3Packages.oslo-metrics: 0.11.0 - 0.14.0
Date: Sun, 25 Jan 2026 14:27:41 +0000
Message-ID: <483651.patch.9c8ae4c4bcbe@nixpkgs.nixlore.dev>
In-Reply-To: <483651@nixpkgs.nixlore.dev>
References: <483651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483651/commits/9c8ae4c4bcbe7887605abd875208b3555e9d2f6b
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openstack/oslo.metrics/compare/0.11.0...0.14.0
---
 pkgs/development/python-modules/oslo-metrics/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oslo-metrics/default.nix b/pkgs/development/python-modules/oslo-metrics/default.nix
index 9ffca9456e20..bcae5f3b226f 100644
--- a/pkgs/development/python-modules/oslo-metrics/default.nix
+++ b/pkgs/development/python-modules/oslo-metrics/default.nix
@@ -19,8 +19,8 @@
 
 buildPythonPackage rec {
   pname = "oslo-metrics";
-  version = "0.11.0";
-  format = "setuptools";
+  version = "0.14.0";
+  pyproject = true;
 
   src = fetchFromGitea {
     domain = "opendev.org";
