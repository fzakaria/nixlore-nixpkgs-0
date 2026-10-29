From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.chalice: 1.33.0 -> 1.34.0
Date: Thu, 29 Oct 2026 11:21:55 +0000
Message-ID: <580471.patch.ab011839a51d@nixpkgs.nixlore.dev>
In-Reply-To: <580471@nixpkgs.nixlore.dev>
References: <580471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580471/commits/ab011839a51d568974a7f0fad625166c8f085c97
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/chalice/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/chalice/default.nix b/pkgs/development/python-modules/chalice/default.nix
index 368940067b0c..2cd9e2f247b3 100644
--- a/pkgs/development/python-modules/chalice/default.nix
+++ b/pkgs/development/python-modules/chalice/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "chalice";
-  version = "1.33.0";
+  version = "1.34.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "chalice";
     tag = finalAttrs.version;
-    hash = "sha256-c5xzgrxRFRlvgMnf/L8rhG7rYJLtuMvDZHYsPaHkdRs=";
+    hash = "sha256-ymE42aUjECzBvIHPexLW9vvAvqlbtdzxkQVRWIkniGk=";
   };
 
   pythonRelaxDeps = [ "pip" ];
