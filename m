From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.skoda-public-api: 1.4.0 -> 1.5.0
Date: Fri, 04 Dec 2026 19:08:29 +0000
Message-ID: <597611.patch.a685bfd4a768@nixpkgs.nixlore.dev>
In-Reply-To: <597611@nixpkgs.nixlore.dev>
References: <597611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597611/commits/a685bfd4a768d0e9c848a3cedda02f75121c9ac2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/skoda-public-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/skoda-public-api/default.nix b/pkgs/development/python-modules/skoda-public-api/default.nix
index 93126372b78b..16314335fb75 100644
--- a/pkgs/development/python-modules/skoda-public-api/default.nix
+++ b/pkgs/development/python-modules/skoda-public-api/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "skoda-public-api";
-  version = "1.4.0";
+  version = "1.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mobility-lab-vsb";
     repo = "skoda-public-api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZWptcESI/tL7dIfXty4IFek1wAccpWeLCXSksqQZdTM=";
+    hash = "sha256-DHK9XgJrp6Z5l3efgiFa0UiKj7YNOA+2pyemNKqXnqQ=";
   };
 
   build-system = [ setuptools ];
