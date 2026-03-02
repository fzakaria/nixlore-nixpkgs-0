From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.otxv2: 1.41 -> 1.5.12
Date: Mon, 02 Mar 2026 05:54:14 +0000
Message-ID: <495714.patch.32f53a46fc5a@nixpkgs.nixlore.dev>
In-Reply-To: <495714@nixpkgs.nixlore.dev>
References: <495714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495714/commits/32f53a46fc5a8e6f3c569306a9b363d087b093a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/otxv2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/otxv2/default.nix b/pkgs/development/python-modules/otxv2/default.nix
index 8c18a76de545..6dc9b8138e3c 100644
--- a/pkgs/development/python-modules/otxv2/default.nix
+++ b/pkgs/development/python-modules/otxv2/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "otxv2";
-  version = "1.41";
+  version = "1.5.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AlienVault-OTX";
     repo = "OTX-Python-SDK";
     tag = version;
-    hash = "sha256-ifBDvUXTEQZo8DY2YD5DrH6rFJSjAhKAKCBOpG8+/zE=";
+    hash = "sha256-JAjBXNsX0Cuni+4L6I1RuaSfors5cBAZ2krPLhIFluY=";
   };
 
   build-system = [ setuptools ];
