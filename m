From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.esper: 3.7 -> 3.9
Date: Fri, 06 Feb 2026 22:49:19 +0000
Message-ID: <487782.patch.f0fde606d850@nixpkgs.nixlore.dev>
In-Reply-To: <487782@nixpkgs.nixlore.dev>
References: <487782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487782/commits/f0fde606d850e0040306cdfcd2f71523a6ce2bb3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/esper/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/esper/default.nix b/pkgs/development/python-modules/esper/default.nix
index ed0dcde557d8..9e770e654e20 100644
--- a/pkgs/development/python-modules/esper/default.nix
+++ b/pkgs/development/python-modules/esper/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "esper";
-  version = "3.7";
+  version = "3.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "benmoran56";
     repo = "esper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dOeF1CyWcR1wLjO0rTjBq6piJN8QXae4dBK4akdQIjk=";
+    hash = "sha256-DX1Q8MZ0k9a2PBFqjZJyK/CV4zGB8mttfqspgPYKnu0=";
   };
 
   build-system = [ flit-core ];
