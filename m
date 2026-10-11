From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pykka: 4.4.2 -> 4.5.0
Date: Sun, 11 Oct 2026 09:33:08 +0000
Message-ID: <572750.patch.1ae87fb4a270@nixpkgs.nixlore.dev>
In-Reply-To: <572750@nixpkgs.nixlore.dev>
References: <572750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572750/commits/1ae87fb4a2708d1a4615e6483b0f7fdbed800d56
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pykka/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pykka/default.nix b/pkgs/development/python-modules/pykka/default.nix
index 96b37163576f..7da79f9b45cc 100644
--- a/pkgs/development/python-modules/pykka/default.nix
+++ b/pkgs/development/python-modules/pykka/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pykka";
-  version = "4.4.2";
+  version = "4.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jodal";
     repo = "pykka";
     tag = "v${version}";
-    hash = "sha256-ij5djc+6CjIC9HLxOJorMFdNRnxOoS37+oAmI8Lo5pc=";
+    hash = "sha256-LE/X8mNWj8aszYsTk0yKVZKW1/B42Zhh7Rk4nVasylI=";
   };
 
   build-system = [ hatchling ];
