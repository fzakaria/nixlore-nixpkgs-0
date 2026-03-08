From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.authlib: remove unused argument
Date: Sun, 08 Mar 2026 10:00:35 +0000
Message-ID: <497853.patch.82cfa2673a64@nixpkgs.nixlore.dev>
In-Reply-To: <497853@nixpkgs.nixlore.dev>
References: <497853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497853/commits/82cfa2673a6478da31cee62523dd5758d4bed56d
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9e0d1ff042f00eb6379edafaf75f0ce79ae452ba)
---
 pkgs/development/python-modules/authlib/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/authlib/default.nix b/pkgs/development/python-modules/authlib/default.nix
index 499d0529b645..a58605f40a55 100644
--- a/pkgs/development/python-modules/authlib/default.nix
+++ b/pkgs/development/python-modules/authlib/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  cacert,
   cachelib,
   cryptography,
   fetchFromGitHub,
