From: "structix" <janek@schoff.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.motmetrics: 1.4.0-unstable-2025-01-14 -> 1.4.0-unstable-2026-07-17
Date: Thu, 12 Nov 2026 22:06:30 +0000
Message-ID: <587401.patch.fcdbe0977d81@nixpkgs.nixlore.dev>
In-Reply-To: <587401@nixpkgs.nixlore.dev>
References: <587401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587401/commits/fcdbe0977d81852624bab658c3c48998105fb9d7
X-GitHub-Login: STRUCTiX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/motmetrics/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/motmetrics/default.nix b/pkgs/development/python-modules/motmetrics/default.nix
index cfec99005e8f..6302b2909dd9 100644
--- a/pkgs/development/python-modules/motmetrics/default.nix
+++ b/pkgs/development/python-modules/motmetrics/default.nix
@@ -22,15 +22,15 @@ let
 in
 buildPythonPackage {
   pname = "motmetrics";
-  version = "${version}-unstable-2025-01-14";
+  version = "${version}-unstable-2026-07-17";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cheind";
     repo = "py-motmetrics";
-    # Latest release is not compatible with pandas 2.0
-    rev = "c199b3e853d589af4b6a7d88f5bcc8b8802fc434";
-    hash = "sha256-DJ82nioW3jdIVo1B623BE8bBhVa1oMzYIkhhit4Z4dg=";
+    # Latest release (1.4.0) is not compatible with pandas >= 2.0
+    rev = "e5ae766fab03b804f485d7c95ee1809b94d32dcc";
+    hash = "sha256-B3uJ7q5r8eb17hHHVe81pKFI+RTwJ7rn5BT11sm20t0=";
   };
 
   build-system = [ setuptools ];
