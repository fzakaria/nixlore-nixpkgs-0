From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ft2-clone: 2.27 -> 2.29
Date: Sun, 08 Nov 2026 17:24:23 +0000
Message-ID: <585014.patch.4d9ee46de5d9@nixpkgs.nixlore.dev>
In-Reply-To: <585014@nixpkgs.nixlore.dev>
References: <585014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585014/commits/4d9ee46de5d9819a97f1b6cefa8ee037e62033b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ft/ft2-clone/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ft/ft2-clone/package.nix b/pkgs/by-name/ft/ft2-clone/package.nix
index e03502d8311c..d17b80b9ce86 100644
--- a/pkgs/by-name/ft/ft2-clone/package.nix
+++ b/pkgs/by-name/ft/ft2-clone/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ft2-clone";
-  version = "2.27";
+  version = "2.29";
 
   src = fetchFromGitHub {
     owner = "8bitbubsy";
     repo = "ft2-clone";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-QzObqTQ6VFE9+QgF8ScaY1oa2YKcCbntbJORDAwqEPA=";
+    hash = "sha256-jko0y7Y8d+5wicCis+PZrEayl/DuOE/RS9SLyS6/vGk=";
   };
 
   nativeBuildInputs = [ cmake ];
