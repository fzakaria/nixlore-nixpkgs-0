From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] python3Packages.badldap: cleanup
Date: Sun, 02 Nov 2025 20:56:55 +0000
Message-ID: <457902.patch.a33cde83015c@nixpkgs.nixlore.dev>
In-Reply-To: <457902@nixpkgs.nixlore.dev>
References: <457902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457902/commits/a33cde83015cb915779f392bd61d02eb5c0b8f72
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/badldap/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/badldap/default.nix b/pkgs/development/python-modules/badldap/default.nix
index 9e57addb9161..4010e0d781fd 100644
--- a/pkgs/development/python-modules/badldap/default.nix
+++ b/pkgs/development/python-modules/badldap/default.nix
@@ -1,13 +1,17 @@
 {
   lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
   asn1crypto,
   asysocks,
   badauth,
-  buildPythonPackage,
-  fetchFromGitHub,
   kerbad,
   prompt-toolkit,
-  setuptools,
   tabulate,
   tqdm,
   unicrypto,
