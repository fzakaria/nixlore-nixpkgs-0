From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.datadog: 0.55.0 -> 0.56.0
Date: Sun, 08 Nov 2026 03:00:31 +0000
Message-ID: <584811.patch.be2cadb269f6@nixpkgs.nixlore.dev>
In-Reply-To: <584811@nixpkgs.nixlore.dev>
References: <584811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584811/commits/be2cadb269f62d81751a1304f81b4f045a6901a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datadog/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/datadog/default.nix b/pkgs/development/python-modules/datadog/default.nix
index e3836b43c8e1..d920fb89f849 100644
--- a/pkgs/development/python-modules/datadog/default.nix
+++ b/pkgs/development/python-modules/datadog/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "datadog";
-  version = "0.55.0";
+  version = "0.56.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "DataDog";
     repo = "datadogpy";
     tag = "v${version}";
-    hash = "sha256-o5Uw84YWYV8FRXwj7fOPm68/ICGjmS2ZL5Wa28/fv+U=";
+    hash = "sha256-ylSCZ59z9Scw/K34mqL0CZDEBoET4n7k5XcgpFkZrbU=";
   };
 
   build-system = [ hatchling ];
