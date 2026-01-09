From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.python-otbr-api: 2.7.0 -> 2.7.1
Date: Fri, 09 Jan 2026 20:08:53 +0000
Message-ID: <478513.patch.3b72253f2256@nixpkgs.nixlore.dev>
In-Reply-To: <478513@nixpkgs.nixlore.dev>
References: <478513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478513/commits/3b72253f2256bd223b3bfb9a51d5acdb974cb9ff
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-libs/python-otbr-api/compare/2.7.0...2.7.1

Changelog: https://github.com/home-assistant-libs/python-otbr-api/releases/tag/2.7.1
---
 pkgs/development/python-modules/python-otbr-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-otbr-api/default.nix b/pkgs/development/python-modules/python-otbr-api/default.nix
index c188a00692b2..09ca4af1c4b9 100644
--- a/pkgs/development/python-modules/python-otbr-api/default.nix
+++ b/pkgs/development/python-modules/python-otbr-api/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "python-otbr-api";
-  version = "2.7.0";
+  version = "2.7.1";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "home-assistant-libs";
     repo = "python-otbr-api";
     tag = version;
-    hash = "sha256-irQ4QvpGIAYYKq0UqLuo7Nrnde905+GJFd4HkxsCDmQ=";
+    hash = "sha256-hFWFi64mRJL5487N6Xm6EQVVaYEzsdg9P2QZYEn758k=";
   };
 
   build-system = [ setuptools ];
