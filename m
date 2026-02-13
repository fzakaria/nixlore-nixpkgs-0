From: "Krishnan Shankar" <krishnans2006@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.chipwhisperer: 5.7.0 -> 6.0.0
Date: Fri, 13 Feb 2026 20:35:06 +0000
Message-ID: <490216.patch.1b0f038d8dce@nixpkgs.nixlore.dev>
In-Reply-To: <490216@nixpkgs.nixlore.dev>
References: <490216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490216/commits/1b0f038d8dcee22f24d2163ad706a026bb90d883
X-GitHub-Login: krishnans2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/chipwhisperer/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/chipwhisperer/default.nix b/pkgs/development/python-modules/chipwhisperer/default.nix
index dcc446611b45..cc5f2c453b0a 100644
--- a/pkgs/development/python-modules/chipwhisperer/default.nix
+++ b/pkgs/development/python-modules/chipwhisperer/default.nix
@@ -34,13 +34,13 @@
 
 buildPythonPackage rec {
   pname = "chipwhisperer";
-  version = "5.7.0";
+  version = "6.0.0b";
 
   src = fetchFromGitHub {
     owner = "newaetech";
     repo = "chipwhisperer";
-    tag = version;
-    hash = "sha256-C7QP044QEP7vmz1lMseLtMTYoKn5SoFV/q9URY7yQ6I=";
+    tag = "v${version}";
+    hash = "sha256-MLav2usbDQ8kE6C8BSvIBWsCXG1UrcpsgLaZfLcX6Jc=";
   };
 
   pyproject = true;
