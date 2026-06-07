From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.update-copyright: enable __structuredAttrs
Date: Sun, 07 Jun 2026 21:12:52 +0000
Message-ID: <529259.patch.4ac9ecb52e22@nixpkgs.nixlore.dev>
In-Reply-To: <529259@nixpkgs.nixlore.dev>
References: <529259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529259/commits/4ac9ecb52e2242927acb26f8b23e84fb7b074a24
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/update-copyright/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/update-copyright/default.nix b/pkgs/development/python-modules/update-copyright/default.nix
index 267d7356dd4b..67f4883a6797 100644
--- a/pkgs/development/python-modules/update-copyright/default.nix
+++ b/pkgs/development/python-modules/update-copyright/default.nix
@@ -10,6 +10,8 @@ buildPythonPackage (finalAttrs: {
   version = "0.6.2";
   format = "setuptools";
 
+  __structuredAttrs = true;
+
   disabled = !isPy3k;
 
   # Has no tests
