From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dasher: fix version, use hash
Date: Wed, 29 Jul 2026 01:36:08 +0000
Message-ID: <546910.patch.92b841734da5@nixpkgs.nixlore.dev>
In-Reply-To: <546910@nixpkgs.nixlore.dev>
References: <546910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546910/commits/92b841734da507be9e900faf640ba5d2992c70ff
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dasher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/dasher/package.nix b/pkgs/by-name/da/dasher/package.nix
index fb3456dbd295..8e5803893aa6 100644
--- a/pkgs/by-name/da/dasher/package.nix
+++ b/pkgs/by-name/da/dasher/package.nix
@@ -21,14 +21,14 @@
 
 stdenv.mkDerivation {
   pname = "dasher";
-  version = "unstable-2021-04-25";
+  version = "5.0-beta-unstable-2021-04-25";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "GNOME";
     repo = "dasher";
     rev = "90c753b87564fa3f42cb2d04e1eb6662dc8e0f8f";
-    sha256 = "sha256-aM05CV68pCRlhfIPyhuHWeRL+tDroB3fVsoX08OU8hY=";
+    hash = "sha256-aM05CV68pCRlhfIPyhuHWeRL+tDroB3fVsoX08OU8hY=";
   };
 
   prePatch = ''
