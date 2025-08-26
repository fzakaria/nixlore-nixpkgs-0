From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rtfunicode: 1.4 -> 2.0
Date: Tue, 26 Aug 2025 22:33:42 +0000
Message-ID: <437314.patch.2e78ebc4a7be@nixpkgs.nixlore.dev>
In-Reply-To: <437314@nixpkgs.nixlore.dev>
References: <437314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437314/commits/2e78ebc4a7be3c7a7d28ca464730fcb793e08482
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rtfunicode/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rtfunicode/default.nix b/pkgs/development/python-modules/rtfunicode/default.nix
index 65e35a36e5cb..180e94ea0f4b 100644
--- a/pkgs/development/python-modules/rtfunicode/default.nix
+++ b/pkgs/development/python-modules/rtfunicode/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "rtfunicode";
-  version = "1.4";
+  version = "2.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "mjpieters";
     repo = "rtfunicode";
     tag = version;
-    hash = "sha256-5lmiazxiEENpdqzVgoKQoG2OW/w5nGmC8odulo2XaLo=";
+    hash = "sha256-mo3kuuK1epcH0Iyi9GYpZOYsUI4etWheyEPdw/S3tJE=";
   };
 
   nativeBuildInputs = [ unittestCheckHook ];
