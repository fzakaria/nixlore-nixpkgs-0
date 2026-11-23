From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.adafruit-pureio: 1.1.12 -> 1.1.13
Date: Mon, 23 Nov 2026 23:09:07 +0000
Message-ID: <592318.patch.3e07703a4bd9@nixpkgs.nixlore.dev>
In-Reply-To: <592318@nixpkgs.nixlore.dev>
References: <592318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592318/commits/3e07703a4bd9eaf86fe4c26e785a0757a8cd86b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/adafruit-pureio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/adafruit-pureio/default.nix b/pkgs/development/python-modules/adafruit-pureio/default.nix
index 33c08d4b6905..406abfa2de18 100644
--- a/pkgs/development/python-modules/adafruit-pureio/default.nix
+++ b/pkgs/development/python-modules/adafruit-pureio/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "adafruit-pureio";
-  version = "1.1.12";
+  version = "1.1.13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "adafruit";
     repo = "Adafruit_Python_PureIO";
     tag = finalAttrs.version;
-    hash = "sha256-yuDPQ30W8tU6kdruE3I0estRIoMU0RyXlowXsgP2r1I=";
+    hash = "sha256-eXms4hL7tVu8d/6/Gocx3zuwZIgcBhwgOebE/Kku+iM=";
   };
 
   build-system = [ setuptools-scm ];
