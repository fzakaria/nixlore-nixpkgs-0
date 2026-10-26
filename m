From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wsgidav: 4.3.5 -> 4.4.0
Date: Mon, 26 Oct 2026 12:25:02 +0000
Message-ID: <579201.patch.4b22ad3ea986@nixpkgs.nixlore.dev>
In-Reply-To: <579201@nixpkgs.nixlore.dev>
References: <579201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579201/commits/4b22ad3ea9868a77bdca8acaa80c19d17d17d76f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wsgidav/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wsgidav/default.nix b/pkgs/development/python-modules/wsgidav/default.nix
index 84ae39fcd8e6..0064f621a69e 100644
--- a/pkgs/development/python-modules/wsgidav/default.nix
+++ b/pkgs/development/python-modules/wsgidav/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "wsgidav";
-  version = "4.3.5";
+  version = "4.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mar10";
     repo = "wsgidav";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LsHVCGXgeXjHJt6VfB+uKsYjqCybBRcweTGvoR8tJ1E=";
+    hash = "sha256-VRndRDgVSCcj9QoqJ8i/nswqTfmVr1D98uU6LZRnASk=";
   };
 
   pythonRelaxDeps = [ "bcrypt" ];
