From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.whitenoise: 6.11.0 -> 6.12.0
Date: Fri, 27 Feb 2026 02:19:43 +0000
Message-ID: <494554.patch.3a9de94773f3@nixpkgs.nixlore.dev>
In-Reply-To: <494554@nixpkgs.nixlore.dev>
References: <494554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494554/commits/3a9de94773f386e085141c6bf9c3c8e5d215863d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/whitenoise/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/whitenoise/default.nix b/pkgs/development/python-modules/whitenoise/default.nix
index 452673cdc3aa..2e8b496ce514 100644
--- a/pkgs/development/python-modules/whitenoise/default.nix
+++ b/pkgs/development/python-modules/whitenoise/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "whitenoise";
-  version = "6.11.0";
+  version = "6.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "evansd";
     repo = "whitenoise";
     tag = version;
-    hash = "sha256-pcU4qa2dlyPfMgyi1O8zME4GukIvKN4MQhFtJJjdn9w=";
+    hash = "sha256-qNya/3oI9413VUGaLPq4vtuLvq9mIGhaYBt+4OhrkOw=";
   };
 
   __darwinAllowLocalNetworking = true;
