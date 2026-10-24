From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyfibaro: 0.8.4 -> 0.8.5
Date: Sat, 24 Oct 2026 19:28:07 +0000
Message-ID: <578456.patch.b7c16f88fc52@nixpkgs.nixlore.dev>
In-Reply-To: <578456@nixpkgs.nixlore.dev>
References: <578456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578456/commits/b7c16f88fc52c87a8e097d7152f392e0d8ff02a8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rappenze/pyfibaro/compare/0.8.4...0.8.5

Changelog: https://github.com/rappenze/pyfibaro/releases/tag/0.8.5
---
 pkgs/development/python-modules/pyfibaro/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyfibaro/default.nix b/pkgs/development/python-modules/pyfibaro/default.nix
index fa51a898a5d3..6f6bb2fdee41 100644
--- a/pkgs/development/python-modules/pyfibaro/default.nix
+++ b/pkgs/development/python-modules/pyfibaro/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyfibaro";
-  version = "0.8.4";
+  version = "0.8.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rappenze";
     repo = "pyfibaro";
     tag = finalAttrs.version;
-    hash = "sha256-9BBlnro7PcalTNs1VN/9ECL77YtxvxAV67d87Mu7akY=";
+    hash = "sha256-eMKaw/E1RLE5HoQa6g+fgmeQaObcOvwrybkHDmeT4dE=";
   };
 
   build-system = [ setuptools ];
