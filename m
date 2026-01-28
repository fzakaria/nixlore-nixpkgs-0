From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.notobuilder: 0-unstable-2026-01-09 -> 0-unstable-2026-01-27
Date: Wed, 28 Jan 2026 00:58:31 +0000
Message-ID: <484595.patch.5d6fcbf27a76@nixpkgs.nixlore.dev>
In-Reply-To: <484595@nixpkgs.nixlore.dev>
References: <484595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484595/commits/5d6fcbf27a7610eaf52d1a863ee05f1c04799e47
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/notobuilder/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/notobuilder/default.nix b/pkgs/development/python-modules/notobuilder/default.nix
index c9fb6b26e16f..6f4198953ea1 100644
--- a/pkgs/development/python-modules/notobuilder/default.nix
+++ b/pkgs/development/python-modules/notobuilder/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage {
   pname = "notobuilder";
-  version = "0-unstable-2026-01-09";
+  version = "0-unstable-2026-01-27";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "notofonts";
     repo = "notobuilder";
-    rev = "424667c0603ecae86424961ad7f8dee97e6b134c";
-    hash = "sha256-FzxYm602w2h58g8D9rk8cJAYWgxMJNMngeWUWnpRfdA=";
+    rev = "5d66754065c6257278d5cb780f6b8dc80d2a686b";
+    hash = "sha256-ba9+X1ybaHW8ZWfrIuZnnJXeFZhkcXO9RXrc37mVz4U=";
   };
 
   postPatch = ''
