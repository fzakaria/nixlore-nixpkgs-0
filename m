From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.openhomedevice: 2.7 -> 2.8
Date: Sat, 28 Nov 2026 22:21:40 +0000
Message-ID: <594749.patch.12a8cbae04db@nixpkgs.nixlore.dev>
In-Reply-To: <594749@nixpkgs.nixlore.dev>
References: <594749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594749/commits/12a8cbae04dbb1b7a8a408715b51164bf21056e9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/openhomedevice/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openhomedevice/default.nix b/pkgs/development/python-modules/openhomedevice/default.nix
index ad3ab542b4c0..43787e202f23 100644
--- a/pkgs/development/python-modules/openhomedevice/default.nix
+++ b/pkgs/development/python-modules/openhomedevice/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "openhomedevice";
-  version = "2.7";
+  version = "2.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bazwilliams";
     repo = "openhomedevice";
     tag = finalAttrs.version;
-    hash = "sha256-Nz9xGB/ugcVy97HN8QIks0bpN+27d5Jv3yHq39OW9x0=";
+    hash = "sha256-MaBUfzh6YF9lJ0cWrSykSvcixcK/CPn5w8rugSRdgms=";
   };
 
   build-system = [ setuptools ];
