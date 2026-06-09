From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python3Packages.pyxdg: enable __structuredAttrs
Date: Tue, 09 Jun 2026 11:58:38 +0000
Message-ID: <529901.patch.fc50ea85acf6@nixpkgs.nixlore.dev>
In-Reply-To: <529901@nixpkgs.nixlore.dev>
References: <529901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529901/commits/fc50ea85acf6b7216a982e043e4d3f8eefe8124a
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyxdg/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pyxdg/default.nix b/pkgs/development/python-modules/pyxdg/default.nix
index 55ab0be4d645..db3083a1c93d 100644
--- a/pkgs/development/python-modules/pyxdg/default.nix
+++ b/pkgs/development/python-modules/pyxdg/default.nix
@@ -9,6 +9,8 @@ buildPythonPackage (finalAttrs: {
   version = "0.28";
   format = "setuptools";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "xdg";
