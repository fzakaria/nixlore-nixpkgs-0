From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyrad: 2.5.4 -> 2.6.0
Date: Wed, 28 Oct 2026 17:01:22 +0000
Message-ID: <580129.patch.8ac8a80a0842@nixpkgs.nixlore.dev>
In-Reply-To: <580129@nixpkgs.nixlore.dev>
References: <580129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580129/commits/8ac8a80a084246bd8680691053566f3c2fcd2582
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyrad/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyrad/default.nix b/pkgs/development/python-modules/pyrad/default.nix
index 19b7d5eb1832..2f344caf5cbe 100644
--- a/pkgs/development/python-modules/pyrad/default.nix
+++ b/pkgs/development/python-modules/pyrad/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyrad";
-  version = "2.5.4";
+  version = "2.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyradius";
     repo = "pyrad";
     tag = finalAttrs.version;
-    hash = "sha256-94BjJRzCSJu/bVuYYKFlJkBcOVcQjmbDJ8QG+JwVpxY=";
+    hash = "sha256-Mubp4kZ98WTaDQlJiKKL48+fT5rqaHDbg6+MFLMqzb0=";
   };
 
   build-system = [ setuptools ];
