From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.withings-sync: 6.0.2 -> 6.1.0
Date: Thu, 15 Oct 2026 21:54:20 +0000
Message-ID: <574626.patch.cb6f4a7a3a59@nixpkgs.nixlore.dev>
In-Reply-To: <574626@nixpkgs.nixlore.dev>
References: <574626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574626/commits/cb6f4a7a3a59fe6e02b64d0e0ab182334de77350
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/withings-sync/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/withings-sync/default.nix b/pkgs/development/python-modules/withings-sync/default.nix
index 41fd81a20f20..1bb998d77eaf 100644
--- a/pkgs/development/python-modules/withings-sync/default.nix
+++ b/pkgs/development/python-modules/withings-sync/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "withings-sync";
-  version = "6.0.2";
+  version = "6.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jaroslawhartman";
     repo = "withings-sync";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-z0rVUFBbPff6xfItLQqbt+uN5Qe/BbVLAH1xMVUSfpA=";
+    hash = "sha256-zwpLWGcYLADREE+SXlvCL1Oh8fEYag8eI+IaMIV8+II=";
   };
 
   postPatch = ''
