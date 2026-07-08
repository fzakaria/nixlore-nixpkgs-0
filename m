From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.persim: enable __structuredAttrs
Date: Wed, 08 Jul 2026 14:53:13 +0000
Message-ID: <539639.patch.f97932818283@nixpkgs.nixlore.dev>
In-Reply-To: <539639@nixpkgs.nixlore.dev>
References: <539639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539639/commits/f97932818283b2d1f3ba55f99e262037d235fa72
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/persim/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/persim/default.nix b/pkgs/development/python-modules/persim/default.nix
index b3231169d3b9..ec7df3e4daad 100644
--- a/pkgs/development/python-modules/persim/default.nix
+++ b/pkgs/development/python-modules/persim/default.nix
@@ -17,6 +17,8 @@ buildPythonPackage (finalAttrs: {
   version = "0.3.8";
   format = "setuptools";
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "persim";
