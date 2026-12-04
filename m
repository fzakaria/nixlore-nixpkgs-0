From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lifx-async: 8.1.2 -> 8.1.3
Date: Fri, 04 Dec 2026 22:43:15 +0000
Message-ID: <597707.patch.3c99984c6ab9@nixpkgs.nixlore.dev>
In-Reply-To: <597707@nixpkgs.nixlore.dev>
References: <597707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597707/commits/3c99984c6ab9e270d17d85d17c33c5adfa614f2a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lifx-async/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lifx-async/default.nix b/pkgs/development/python-modules/lifx-async/default.nix
index 213884a2c128..c120273b5d2b 100644
--- a/pkgs/development/python-modules/lifx-async/default.nix
+++ b/pkgs/development/python-modules/lifx-async/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lifx-async";
-  version = "8.1.2";
+  version = "8.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Djelibeybi";
     repo = "lifx-async";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tkkKMVdTayIT5nUpVOC+H/LT9W1XSaAIT70JxHs7cVg=";
+    hash = "sha256-5S+NeACieMwL5Pm6e86gGJjFM5hqcGMiye4jZPLxdbs=";
   };
 
   build-system = [ hatchling ];
