From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.deezer-python: 7.3.0 -> 7.4.0
Date: Sat, 15 Aug 2026 12:26:46 +0000
Message-ID: <552964.patch.0dd570416c02@nixpkgs.nixlore.dev>
In-Reply-To: <552964@nixpkgs.nixlore.dev>
References: <552964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552964/commits/0dd570416c02ac0f5f23c72903433b69af1093fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/deezer-python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/deezer-python/default.nix b/pkgs/development/python-modules/deezer-python/default.nix
index 339925f900b8..980c264b0b85 100644
--- a/pkgs/development/python-modules/deezer-python/default.nix
+++ b/pkgs/development/python-modules/deezer-python/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "deezer-python";
-  version = "7.3.0";
+  version = "7.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "browniebroke";
     repo = "deezer-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pCrPlEbt5Mx8qGjewR5+Z/W7rFEehqd7QRrtvPGyKJk=";
+    hash = "sha256-i9zq96imTNWF43DQoTkXCgNusfdVDNOKEN5ELS6R5YU=";
   };
 
   build-system = [ setuptools ];
