From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] treewide: remove `disabled = pythonOlder "3.4"`
Date: Sat, 19 Jul 2025 09:22:43 +0000
Message-ID: <426616.patch.895a724619da@nixpkgs.nixlore.dev>
In-Reply-To: <426616@nixpkgs.nixlore.dev>
References: <426616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426616/commits/895a724619dafda672caa1db66994af0bc3caf91
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/emojis/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/emojis/default.nix b/pkgs/development/python-modules/emojis/default.nix
index 49e9307b9bff..6a5317e4783b 100644
--- a/pkgs/development/python-modules/emojis/default.nix
+++ b/pkgs/development/python-modules/emojis/default.nix
@@ -17,8 +17,6 @@ buildPythonPackage {
 
   build-system = [ setuptools ];
 
-  disabled = pythonOlder "3.4";
-
   src = fetchFromGitHub {
     owner = "alexandrevicenzi";
     repo = "emojis";
