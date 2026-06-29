From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.steamloop: 1.2.1 -> 1.2.3
Date: Mon, 29 Jun 2026 01:11:29 +0000
Message-ID: <536500.patch.db3b03ee51c8@nixpkgs.nixlore.dev>
In-Reply-To: <536500@nixpkgs.nixlore.dev>
References: <536500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536500/commits/db3b03ee51c8116bba2d49db843e4670708f8e3b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/steamloop/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/steamloop/default.nix b/pkgs/development/python-modules/steamloop/default.nix
index 579e53d9f424..d7dd3692c0b1 100644
--- a/pkgs/development/python-modules/steamloop/default.nix
+++ b/pkgs/development/python-modules/steamloop/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "steamloop";
-  version = "1.2.1";
+  version = "1.2.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hvaclibs";
     repo = "steamloop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0uzx1lW34sBWq06dR+ajPZ5VfUSTQHGSB/hoy1fLKLo=";
+    hash = "sha256-7AxUEe57OpDi2ofbKWvdcFCoq7ARXtlKpiJQyQX891c=";
   };
 
   build-system = [ setuptools ];
