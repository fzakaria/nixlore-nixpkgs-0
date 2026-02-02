From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.pubnub: 10.5.0 -> 10.6.0
Date: Mon, 02 Feb 2026 01:37:17 +0000
Message-ID: <486121.patch.f0920b78b79a@nixpkgs.nixlore.dev>
In-Reply-To: <486121@nixpkgs.nixlore.dev>
References: <486121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486121/commits/f0920b78b79a958242600c2f77db226c07c6354b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pubnub/python/compare/10.5.0...10.6.0

Changelog: https://github.com/pubnub/python/releases/tag/10.6.0
---
 pkgs/development/python-modules/pubnub/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pubnub/default.nix b/pkgs/development/python-modules/pubnub/default.nix
index 5f80badd3e3a..7d6b9db60c05 100644
--- a/pkgs/development/python-modules/pubnub/default.nix
+++ b/pkgs/development/python-modules/pubnub/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "pubnub";
-  version = "10.5.0";
+  version = "10.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pubnub";
     repo = "python";
     tag = version;
-    hash = "sha256-4EqP3HZuSXYB5P6xvPuwTou/2zHS0ClaAy42knbCMhc=";
+    hash = "sha256-LInaKPvdRdVI71UpVZRKjRPvqGiQ4qzRC1uTTzFmHmA=";
   };
 
   pythonRelaxDeps = [ "httpx" ];
