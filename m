From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylookyloo: 1.40.0 -> 1.40.1
Date: Mon, 10 Aug 2026 14:49:25 +0000
Message-ID: <551167.patch.245b4e5ae688@nixpkgs.nixlore.dev>
In-Reply-To: <551167@nixpkgs.nixlore.dev>
References: <551167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551167/commits/245b4e5ae6883d83b8fb1ae96835b64d7704f1aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylookyloo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylookyloo/default.nix b/pkgs/development/python-modules/pylookyloo/default.nix
index 351faa61db91..010dda0e6fcf 100644
--- a/pkgs/development/python-modules/pylookyloo/default.nix
+++ b/pkgs/development/python-modules/pylookyloo/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pylookyloo";
-  version = "1.40.0";
+  version = "1.40.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Lookyloo";
     repo = "PyLookyloo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2SeEAzVMS4tyOU2WZw7wx+fOgyKnrQxMb6dJRjbSplU=";
+    hash = "sha256-iVlLLpfzrTK4SWZCFuv8+VS1ckvEVc4LayRrKCrbS6I=";
   };
 
   build-system = [ poetry-core ];
