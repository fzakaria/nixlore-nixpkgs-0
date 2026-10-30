From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-hotspring: 3.1.0 -> 5.0.1
Date: Fri, 30 Oct 2026 23:26:35 +0000
Message-ID: <581181.patch.7f9f92441091@nixpkgs.nixlore.dev>
In-Reply-To: <581181@nixpkgs.nixlore.dev>
References: <581181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581181/commits/7f9f92441091a15b0b6a645505281233d1b66eb3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-hotspring/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-hotspring/default.nix b/pkgs/development/python-modules/python-hotspring/default.nix
index d3134284acaf..69ab5cad8ab1 100644
--- a/pkgs/development/python-modules/python-hotspring/default.nix
+++ b/pkgs/development/python-modules/python-hotspring/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-hotspring";
-  version = "3.1.0";
+  version = "5.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Moustachauve";
     repo = "python-hotspring";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nxNoP14fb/kh9IysFUA9kJFLeeryQJiiivmzRezl01Q=";
+    hash = "sha256-6gee3dxSMsqOYmEJR+BiQWOK96ZAoqciI0qKTRUUyqE=";
   };
 
   build-system = [ poetry-core ];
