From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.manimpango: 0.7.0 -> 0.7.1
Date: Wed, 28 Oct 2026 19:06:54 +0000
Message-ID: <580193.patch.5e27925876c8@nixpkgs.nixlore.dev>
In-Reply-To: <580193@nixpkgs.nixlore.dev>
References: <580193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580193/commits/5e27925876c852674ad8a4a264d2b10279e7d5ac
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/manimpango/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/manimpango/default.nix b/pkgs/development/python-modules/manimpango/default.nix
index 2f2ba598a4e0..65c000173be9 100644
--- a/pkgs/development/python-modules/manimpango/default.nix
+++ b/pkgs/development/python-modules/manimpango/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "manimpango";
-  version = "0.7.0";
+  version = "0.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ManimCommunity";
     repo = "manimpango";
     tag = "v${version}";
-    hash = "sha256-AGqFMJ6WiUNBq/b/JvnA3RgpHF7quoZTSp+v4WJ89A4=";
+    hash = "sha256-oZBrDAnI53Q51WMkfCr+zABilbhSgO34GAUD5arpx+o=";
   };
 
   postPatch = ''
