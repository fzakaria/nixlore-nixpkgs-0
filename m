From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.notobuilder: 0-unstable-2026-01-30 -> 0-unstable-2026-02-25
Date: Wed, 25 Feb 2026 17:56:01 +0000
Message-ID: <494102.patch.0abcbdefbbc4@nixpkgs.nixlore.dev>
In-Reply-To: <494102@nixpkgs.nixlore.dev>
References: <494102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494102/commits/0abcbdefbbc4ccca2412d71f0802291aa7ccb422
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/notobuilder/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/notobuilder/default.nix b/pkgs/development/python-modules/notobuilder/default.nix
index 894b71e0712f..630155548bdb 100644
--- a/pkgs/development/python-modules/notobuilder/default.nix
+++ b/pkgs/development/python-modules/notobuilder/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage {
   pname = "notobuilder";
-  version = "0-unstable-2026-01-30";
+  version = "0-unstable-2026-02-25";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "notofonts";
     repo = "notobuilder";
-    rev = "0fa2bd755e02d57630d1f5ff7cda965454e68022";
-    hash = "sha256-ZqB/jv3KwRIiZST2Ghe3DLxnfeRDpx83LooCAdYwh5E=";
+    rev = "5c15f266be1f24587adad807e2f1f3ff9ff537a8";
+    hash = "sha256-Tw1riTHORtIpOq8PjSspIR044TBupYgXkI8fBiBkgJI=";
   };
 
   postPatch = ''
