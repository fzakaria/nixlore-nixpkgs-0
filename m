From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.audio-metadata: add pendulum
Date: Mon, 29 Sep 2025 07:18:05 +0000
Message-ID: <447096.patch.67a463c4bc5c@nixpkgs.nixlore.dev>
In-Reply-To: <447096@nixpkgs.nixlore.dev>
References: <447096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447096/commits/67a463c4bc5cb6d177847cf0e7b58e54ba597afe
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/audio-metadata/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/audio-metadata/default.nix b/pkgs/development/python-modules/audio-metadata/default.nix
index cbee0a61aacb..6e589f4ff4f4 100644
--- a/pkgs/development/python-modules/audio-metadata/default.nix
+++ b/pkgs/development/python-modules/audio-metadata/default.nix
@@ -7,6 +7,7 @@
   fetchFromGitHub,
   fetchpatch,
   more-itertools,
+  pendulum,
   poetry-core,
   pprintpp,
   pythonOlder,
@@ -39,6 +40,7 @@ buildPythonPackage rec {
   pythonRelaxDeps = [
     "attrs"
     "more-itertools"
+    "pendulum"
   ];
 
   build-system = [ poetry-core ];
@@ -48,6 +50,7 @@ buildPythonPackage rec {
     bidict
     bitstruct
     more-itertools
+    pendulum
     pprintpp
     tbm-utils
   ];
