From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.parsnip: categorize inputs
Date: Sun, 12 Jul 2026 09:13:59 +0000
Message-ID: <540990.patch.39510dfd3f44@nixpkgs.nixlore.dev>
In-Reply-To: <540990@nixpkgs.nixlore.dev>
References: <540990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540990/commits/39510dfd3f4428c2566e0d6014dab772dacdf26e
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/parsnip/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/parsnip/default.nix b/pkgs/development/python-modules/parsnip/default.nix
index 01cc2248d975..e5b7af805993 100644
--- a/pkgs/development/python-modules/parsnip/default.nix
+++ b/pkgs/development/python-modules/parsnip/default.nix
@@ -2,9 +2,15 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
   setuptools,
+
+  # dependencies
   more-itertools,
   numpy,
+
+  # tests
   ase,
   gemmi,
   pycifrw,
