From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pysmarlaapi: 0.9.2 -> 0.9.3
Date: Thu, 25 Dec 2025 10:32:48 +0000
Message-ID: <474058.patch.f7f333d9b37f@nixpkgs.nixlore.dev>
In-Reply-To: <474058@nixpkgs.nixlore.dev>
References: <474058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474058/commits/f7f333d9b37f3e1fca5d7675b9c075fbc2afd1d7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Explicatis-GmbH/pysmarlaapi/compare/0.9.2...0.9.3

Changelog: https://github.com/Explicatis-GmbH/pysmarlaapi/releases/tag/0.9.3
---
 pkgs/development/python-modules/pysmarlaapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysmarlaapi/default.nix b/pkgs/development/python-modules/pysmarlaapi/default.nix
index 694d5c6fd076..a80fb0d190ec 100644
--- a/pkgs/development/python-modules/pysmarlaapi/default.nix
+++ b/pkgs/development/python-modules/pysmarlaapi/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pysmarlaapi";
-  version = "0.9.2";
+  version = "0.9.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Explicatis-GmbH";
     repo = "pysmarlaapi";
     tag = version;
-    hash = "sha256-UNI0T9YVvtfPJJQIA04ofZ42ZvYo7Kli3+snY5RlVBU=";
+    hash = "sha256-VnWGBTbs6c5WU1mGcUNRsFjdWUN5yA6TOD9qmQASxIw=";
   };
 
   build-system = [ flit-core ];
