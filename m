From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.chirpstack-api: 4.20.0 -> 4.20.2
Date: Mon, 30 Nov 2026 18:15:01 +0000
Message-ID: <595695.patch.b186f601c99d@nixpkgs.nixlore.dev>
In-Reply-To: <595695@nixpkgs.nixlore.dev>
References: <595695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595695/commits/b186f601c99db282cb662563355d1ce2770fa579
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/chirpstack-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/chirpstack-api/default.nix b/pkgs/development/python-modules/chirpstack-api/default.nix
index 3f7f17fccfc3..0cb27e54a509 100644
--- a/pkgs/development/python-modules/chirpstack-api/default.nix
+++ b/pkgs/development/python-modules/chirpstack-api/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "chirpstack-api";
-  version = "4.20.0";
+  version = "4.20.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "chirpstack";
     repo = "chirpstack";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-be2RT+lQvZc0+GbihpLwPgMXb4qOF+xWQ45tuvul0Rg=";
+    hash = "sha256-mNXgpKM8ScsiwGjwMOcQRDg5trsLEWjUMXhxGG+qNpU=";
   };
 
   build-system = [ setuptools ];
