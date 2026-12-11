From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jello: 2.0.0 -> 2.1.0
Date: Fri, 11 Dec 2026 08:01:33 +0000
Message-ID: <600666.patch.c5e59d9077a7@nixpkgs.nixlore.dev>
In-Reply-To: <600666@nixpkgs.nixlore.dev>
References: <600666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600666/commits/c5e59d9077a770f977bef0f46afbd9dc436bad20
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211080133.ElA4RghbxJM2dcKOgxfOH_BfUedaaH84wNHL_x0NY0o@z>

---
 pkgs/development/python-modules/jello/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jello/default.nix b/pkgs/development/python-modules/jello/default.nix
index 94be2fe90c27..ba5e06467204 100644
--- a/pkgs/development/python-modules/jello/default.nix
+++ b/pkgs/development/python-modules/jello/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "jello";
-  version = "2.0.0";
+  version = "2.1.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "kellyjonbrazil";
     repo = "jello";
     tag = "v${version}";
-    hash = "sha256-ew2+wAM5e0bvaxK5YbfrOAdXuYHRDDwx+mRufkQhpFw=";
+    hash = "sha256-8W6oixI3IEx86Iw/HtRoDzDRokCn9vrcsoUIgqLo/xc=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
