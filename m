From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mscerts: 2026.10.27 -> 2026.11.17
Date: Tue, 17 Nov 2026 22:49:03 +0000
Message-ID: <589670.patch.e156c0fe1456@nixpkgs.nixlore.dev>
In-Reply-To: <589670@nixpkgs.nixlore.dev>
References: <589670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589670/commits/e156c0fe1456976e9227f8c38c9dd21ef99acf86
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mscerts/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mscerts/default.nix b/pkgs/development/python-modules/mscerts/default.nix
index 559dc719bfe9..694607708ecc 100644
--- a/pkgs/development/python-modules/mscerts/default.nix
+++ b/pkgs/development/python-modules/mscerts/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mscerts";
-  version = "2026.10.27";
+  version = "2026.11.17";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ralphje";
     repo = "mscerts";
     tag = finalAttrs.version;
-    hash = "sha256-XK81okmD7ZYNvwVu20kii6zQFLCcMNJ80Lxpm/hjVIs=";
+    hash = "sha256-K1WnNQqeyck9p22tI65ULoypZSIYO0qwMfZxMY2t+w4=";
   };
 
   build-system = [ setuptools ];
