From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dirigera: 1.4.0 -> 1.4.1
Date: Fri, 23 Oct 2026 12:01:22 +0000
Message-ID: <577818.patch.35c1ed8ff0e3@nixpkgs.nixlore.dev>
In-Reply-To: <577818@nixpkgs.nixlore.dev>
References: <577818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577818/commits/35c1ed8ff0e30bb5da1eea187fa0a2703aa7c3fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dirigera/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dirigera/default.nix b/pkgs/development/python-modules/dirigera/default.nix
index 9ed7b259b70f..a64894580a9a 100644
--- a/pkgs/development/python-modules/dirigera/default.nix
+++ b/pkgs/development/python-modules/dirigera/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "dirigera";
-  version = "1.4.0";
+  version = "1.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Leggin";
     repo = "dirigera";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-V3vANdCxlt9SCsU+apxGL8BWYyeMJxekGoYRM3da3tM=";
+    hash = "sha256-feCdIXw1mm8lhvv4tQ4zM9wLBWSzeBa6pHxPPmDbN8s=";
   };
 
   build-system = [ setuptools ];
