From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-netapp: 0.10.2 -> 0.10.3
Date: Fri, 16 Oct 2026 09:39:07 +0000
Message-ID: <574780.patch.ed8cf0d8aa2c@nixpkgs.nixlore.dev>
In-Reply-To: <574780@nixpkgs.nixlore.dev>
References: <574780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574780/commits/ed8cf0d8aa2ceae81c7686b0336f02033a8678d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-netapp/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-netapp/default.nix b/pkgs/development/python-modules/google-cloud-netapp/default.nix
index e993d9d1a802..90fbc0eac3d6 100644
--- a/pkgs/development/python-modules/google-cloud-netapp/default.nix
+++ b/pkgs/development/python-modules/google-cloud-netapp/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "google-cloud-netapp";
-  version = "0.10.2";
+  version = "0.10.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "google-cloud-python";
     tag = "google-cloud-netapp-v${finalAttrs.version}";
-    hash = "sha256-b0FYupZU0ZNeIL9xJIqEXgg7ToRCQLjiswJ67YzX7OI=";
+    hash = "sha256-3mW9h+eIJbSqhWM/AHeGb+AKK2SH+rNXU/JKDmkXlWc=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/packages/google-cloud-netapp";
